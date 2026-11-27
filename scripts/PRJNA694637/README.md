# PRJNA694637: PERFECT trial, longitudinal bulk RNA-seq of esophageal adenocarcinoma on neoadjuvant chemoradiotherapy + atezolizumab

- **GEO / SRA / BioProject**: GSE165252 / SRP303154 / PRJNA694637. 77 GSMs (GSM5033944 to GSM5034020), 377 SRA runs. Platform GPL20301. Public 2021-02-04.
- **Publication**: van den Ende T, de Clercq NC, van Berge Henegouwen MI, et al. Neoadjuvant Chemoradiotherapy Combined with Atezolizumab for Resectable Esophageal Adenocarcinoma: A Single-arm Phase II Feasibility Trial (PERFECT). *Clin Cancer Res* 2021;27(12):3351-3359. PMID 33504550; DOI [10.1158/1078-0432.CCR-20-4443](https://doi.org/10.1158/1078-0432.CCR-20-4443). There is no PMCID and no PMC full text. Related items: a Catenacci commentary in the same issue (p. 3269, PMID 33824165) and a Thoracic Cancer commentary (PMID 33973394, PMC8201525).
- **Disease**: Resectable esophageal or gastroesophageal-junction adenocarcinoma (rEAC). Registry eligibility: <T4b, N0/N+, M0; T1N0 excluded.
- **Treatment / agent**: CROSS neoadjuvant chemoradiotherapy (carboplatin + paclitaxel + 41.4 Gy in 23 x 1.8 Gy) combined with 5 cycles of atezolizumab (anti-PD-L1, 1,200 mg), followed by esophagectomy. Sources: paper abstract; NCT03087864.
- **Trial**: PERFECT, NCT03087864. Single-arm phase II feasibility trial, n = 40, started 2017-06. Funded by Hoffmann-La Roche.
- **Institution(s)**: Amsterdam UMC (sponsor AMC-UvA; GEO submitter: T. van den Ende, M.P. Dings, M.F. Bijlsma) and UMC Utrecht (registry collaborator).

## Study design
- **Cohort**: 40 patients enrolled. 34 (85%) received all atezolizumab cycles; 33 (83%) went to surgery. The 7 who did not had progression (n=4), chose not to (n=2) or died (n=1). Source: paper abstract.
- **Schedule**: CROSS nCRT (5 weeks) combined with 5 cycles of atezolizumab 1,200 mg (abstract). Per a web-search excerpt of the paper and secondary reviews (not verified against the full text): atezolizumab was given in weeks 1 and 4 alongside nCRT, then as monotherapy in weeks 7, 10 and 13, with surgery from about week 14.
- **Biopsies**: baseline endoscopic biopsy (pre-treatment); on-treatment endoscopic biopsy in **week 3** (GEO overall design: "on-treatment (3rd week)"); and the resection specimen. GEO says the resection specimen was sequenced only "in case a poor response was suspected" (GEO series summary). Per the paper (search excerpt), 1 patient was excluded from the on-treatment analyses because the biopsy was taken in week 4. Which patient this was is not reported in GEO.
- **Sample QC before sequencing** (GEO extract protocol): snap-frozen biopsies; tumour cell percentage estimated on H&E; only sequenced if tumour content was ≥30% and RNA was ≥20 ng/µl.
- **Endpoints**: The primary endpoint was feasibility, defined as ≥75% of patients completing 5 cycles of atezolizumab. Secondary endpoints included toxicity, pathological response (Mandard), R0 rate, PFS and OS (registry; abstract). A propensity-matched cohort treated with nCRT alone was the comparator for pathological response, PFS and OS. The biomarker work (IHC, RNA-seq) was exploratory.

## Response definition
- **Paper**: Pathological response was scored with **Mandard tumour regression grade (TRG)** (registry secondary outcome). For the biomarker/RNA-seq analyses, a web-search excerpt of the paper's Methods gives **responders = TRG 1-2** and **non-responders = TRG 3-5 or progression before surgery**. This wording could not be checked against the full text, because the publisher page returned 403 and there is no PMC copy. pCR (TRG1) was 25% (10/40) (abstract). Response is a single patient-level outcome assessed at resection, about 14 weeks after the start of treatment. It is not a RECIST measure, so "SD" does not apply.
- **GEO / run table `response` field**: `responder`, `non-responder`, or missing (run table: `NA`). This is a patient-level label repeated on every sample from that patient. At patient level, GEO has 14 responders, 23 non-responders (patient 3 included) and 3 patients with no label (24, 29, 44). GEO does not explain the missing labels. If the "progression before surgery = non-responder" rule is correct, the 3 unlabelled patients plausibly match the 3 non-operated patients without progression (2 patient choice + 1 death). This is an inference, not a reported fact.
- In the paper, response was compared **within each timepoint** (baseline R vs NR; on-treatment R vs NR). Pooling timepoints does not match the paper's analysis.

## Samples and sequencing
| | n |
|---|---|
| GEO GSMs | 77 (40 patients) |
| SRA runs | 377: 75 GSMs × 5 runs, plus 1 run each for GSM5033975 and GSM5033982 |
| local `samples.csv` | 377 runs / 77 GSMs (GSM5033975 / SRR13521240 has just been added) |
| local `02_salmon` and `03_rmskProfiler/se.rds` | 76 (GSM5033975 still absent until the pipeline is re-run) |

- **Timepoints (GEO titles)**: 35 baseline, 31 on-treatment, 11 resection. By patient: 18 have baseline + on-treatment; 8 have baseline + on-treatment + resection; 3 have on-treatment + resection; 9 are baseline-only; 2 are on-treatment-only.
- **Tissue**: snap-frozen (fresh-frozen) tumour biopsies, total RNA (Qiagen AllPrep DNA/RNA/miRNA). This is not FFPE (GEO extract protocol).
- **Library prep**: "standard Illumina protocols". The kit is not reported (GEO). The data are **stranded, reverse (dUTP-type)**: salmon `libType A` auto-detected `SR` for all 76 local samples, with sense-strand fractions below 0.03% (our `02_salmon/*/lib_format_counts.json`). This is **not** QuantSeq-like. QuantSeq FWD would read as `SF`, and read 1 shows no poly(A)/poly(T) enrichment (about 0.2-0.8% of reads contain a 12-mer homopolymer). Whether the library was poly(A)-selected or rRNA-depleted is not reported.
- **Read layout**: GEO says "single read consisting of 50bp". SRA lists `LibraryLayout = PAIRED` with AvgSpotLen 58, which is 51 bp read 1 plus a 7 bp technical/index read. Only `_1` fastqs exist locally. **Process as single-end, 51 bp.** SRR13521240 (GSM5033975) has AvgSpotLen 51 (no index read stored) and a fastq without the `_1` suffix. Its reads are also 51 bp, so it is not a different read-length batch (verified audit).
- **Platform / depth**: Illumina HiSeq 4000. GEO states about 100 M reads per sample. Observed: 2.54-9.58 Gb per GSM (median 6.0 Gb), and 44-165 M reads processed by salmon (median 104 M). GSM5033982 is the shallowest sample (1 run, 2.54 Gb, 44 M reads).
- **Possible batch**: GEO `description` IDs are `TE2004-NN-atr` for 75 samples, but `AZ2008-39TE` (GSM5033975) and `AZ1911-049TE` (GSM5033982) for the two single-run samples. These may be separately sequenced libraries; GEO does not say so explicitly.
- **Original processing (GEO)**: STAR 2.7.1 to hg19, annotated with Gencode v32, then DESeq2 VST. Gencode v32 is a GRCh38 release, so the hg19 / Gencode v32 pairing is inconsistent as stated. Supplementary files: `GSE165252_norm.cnt_PERFECT.txt.gz` and `GSE165252_vst_PERFECT.txt.gz`.

## Metadata available
Run table (`doc/PRJNA694637_SraRunTable.csv`) after `janitor::clean_names()`. Counts are per run (n=377) and per GSM (n=77).

| column | levels (runs / GSMs) | use |
|---|---|---|
| `geo_accession_exp` | 77 GSMs | sample ID (= `colnames(se)`) |
| `response` | non-responder 240 / 48; responder 107 / 23; NA 30 / 6 | outcome (patient-level) |
| `source_name` | endoscopic tumor biopsy 322 / 66; resection tumor biopsy 55 / 11 | equals timepoint == resection |
| `tissue` | esophageal adenocarcinoma (constant) | none |
| `treatment` | neoadjuvant chemoradiotherapy + atezolizumab (constant) | none |
| `avg_spot_len` | 58: 376 runs; 51: 1 run (SRR13521240) | read-layout artefact, see above |
| `library_layout` | PAIRED (constant, misleading) | none |
| `instrument` | Illumina HiSeq 4000 (constant) | none |
| `bio_sample`, `experiment`, `sample_name` | 77 distinct | IDs |

**Not in the run table**: patient and timepoint. These exist only in the GEO sample title (`Patient tumor sample_<patient>_<baseline|on_treatment|resection>`), which is embedded in the local fastq file names (parsed in `02_analysis.qmd`). The GEO `description` field (library ID) is also not in the run table. GEO has no age, sex, stage, TRG, PD-L1 CPS, tumour percentage or survival data per sample.

## Sample table
R = responder, NR = non-responder (GEO). "Mapped %" is the salmon mapping rate against the rmskProfiler index (local). "01 outlier" marks the 10 samples hard-coded as outliers in `01_analysis.qmd` (RLE-based).

| GSM | Pt | Timepoint | Resp | Runs | Gb | GEO description | Mapped % | In se | 01 outlier |
|---|---|---|---|---|---|---|---|---|---|
| GSM5033944 | 1 | on_treatment | NR | 5 | 5.10 | TE2004-01-atr | 64.4 | yes | |
| GSM5033945 | 1 | resection | NR | 5 | 4.00 | TE2004-02-atr | 83.3 | yes | |
| GSM5033946 | 2 | baseline | NR | 5 | 5.11 | TE2004-03-atr | 78.9 | yes | |
| GSM5033947 | 2 | on_treatment | NR | 5 | 6.24 | TE2004-04-atr | 47.2 | yes | |
| GSM5033948 | 3 | baseline | NR | 5 | 5.93 | TE2004-05-atr | 36.6 | yes | |
| GSM5033949 | 3 | on_treatment | NR | 5 | 3.73 | TE2004-06-atr | 52.1 | yes | yes |
| GSM5033950 | 3 | resection | NA | 5 | 6.15 | TE2004-07-atr | 61.0 | yes | |
| GSM5033951 | 4 | baseline | R | 5 | 6.16 | TE2004-08-atr | 53.3 | yes | |
| GSM5033952 | 6 | baseline | R | 5 | 5.66 | TE2004-09-atr | 24.8 | yes | |
| GSM5033953 | 7 | baseline | R | 5 | 5.99 | TE2004-10-atr | 36.1 | yes | |
| GSM5033954 | 7 | on_treatment | R | 5 | 5.98 | TE2004-11-atr | 70.7 | yes | |
| GSM5033955 | 8 | baseline | NR | 5 | 5.15 | TE2004-12-atr | 57.2 | yes | |
| GSM5033956 | 9 | on_treatment | NR | 5 | 8.23 | TE2004-13-atr | 68.6 | yes | |
| GSM5033957 | 9 | resection | NR | 5 | 6.79 | TE2004-14-atr | 55.8 | yes | |
| GSM5033958 | 10 | baseline | NR | 5 | 7.80 | TE2004-15-atr | 66.3 | yes | |
| GSM5033959 | 10 | on_treatment | NR | 5 | 5.39 | TE2004-16-atr | 35.6 | yes | yes |
| GSM5033960 | 11 | baseline | NR | 5 | 4.99 | TE2004-17-atr | 50.2 | yes | |
| GSM5033961 | 11 | on_treatment | NR | 5 | 4.89 | TE2004-18-atr | 56.2 | yes | |
| GSM5033962 | 12 | baseline | R | 5 | 7.20 | TE2004-19-atr | 69.9 | yes | |
| GSM5033963 | 12 | on_treatment | R | 5 | 6.21 | TE2004-20-atr | 33.0 | yes | |
| GSM5033964 | 15 | baseline | NR | 5 | 8.14 | TE2004-21-atr | 69.9 | yes | |
| GSM5033965 | 15 | on_treatment | NR | 5 | 5.59 | TE2004-22-atr | 57.0 | yes | |
| GSM5033966 | 17 | baseline | NR | 5 | 7.29 | TE2004-23-atr | 64.5 | yes | |
| GSM5033967 | 17 | on_treatment | NR | 5 | 6.02 | TE2004-24-atr | 75.5 | yes | |
| GSM5033968 | 17 | resection | NR | 5 | 6.41 | TE2004-25-atr | 79.7 | yes | |
| GSM5033969 | 18 | baseline | R | 5 | 6.75 | TE2004-26-atr | 72.6 | yes | |
| GSM5033970 | 18 | on_treatment | R | 5 | 5.77 | TE2004-27-atr | 75.0 | yes | |
| GSM5033971 | 19 | on_treatment | R | 5 | 9.58 | TE2004-28-atr | 3.8 | yes | yes |
| GSM5033972 | 20 | baseline | NR | 5 | 8.33 | TE2004-29-atr | 74.8 | yes | |
| GSM5033973 | 20 | on_treatment | NR | 5 | 5.04 | TE2004-30-atr | 43.1 | yes | |
| GSM5033974 | 20 | resection | NR | 5 | 8.95 | TE2004-31-atr | 82.5 | yes | |
| GSM5033975 | 21 | baseline | R | 1 | 3.03 | AZ2008-39TE | not run | no | |
| GSM5033976 | 22 | baseline | NR | 5 | 5.28 | TE2004-32-atr | 73.6 | yes | |
| GSM5033977 | 22 | on_treatment | NR | 5 | 5.81 | TE2004-33-atr | 76.9 | yes | |
| GSM5033978 | 23 | baseline | NR | 5 | 5.48 | TE2004-34-atr | 76.8 | yes | |
| GSM5033979 | 23 | on_treatment | NR | 5 | 5.11 | TE2004-35-atr | 58.9 | yes | yes |
| GSM5033980 | 23 | resection | NR | 5 | 6.44 | TE2004-36-atr | 64.2 | yes | |
| GSM5033981 | 24 | baseline | NA | 5 | 5.90 | TE2004-37-atr | 60.7 | yes | |
| GSM5033982 | 25 | baseline | R | 1 | 2.54 | AZ1911-049TE | 61.5 | yes | |
| GSM5033983 | 25 | on_treatment | R | 5 | 6.82 | TE2004-38-atr | 60.6 | yes | |
| GSM5033984 | 25 | resection | R | 5 | 7.59 | TE2004-39-atr | 79.2 | yes | |
| GSM5033985 | 26 | baseline | R | 5 | 6.90 | TE2004-40-atr | 79.5 | yes | |
| GSM5033986 | 26 | on_treatment | R | 5 | 5.59 | TE2004-41-atr | 76.6 | yes | |
| GSM5033987 | 28 | baseline | NR | 5 | 5.03 | TE2004-42-atr | 66.0 | yes | |
| GSM5033988 | 28 | on_treatment | NR | 5 | 5.73 | TE2004-43-atr | 59.9 | yes | |
| GSM5033989 | 29 | baseline | NA | 5 | 5.63 | TE2004-44-atr | 65.5 | yes | |
| GSM5033990 | 29 | on_treatment | NA | 5 | 5.87 | TE2004-45-atr | 66.3 | yes | |
| GSM5033991 | 30 | baseline | NR | 5 | 5.37 | TE2004-46-atr | 52.6 | yes | yes |
| GSM5033992 | 30 | on_treatment | NR | 5 | 6.39 | TE2004-47-atr | 74.7 | yes | |
| GSM5033993 | 31 | baseline | NR | 5 | 6.02 | TE2004-48-atr | 10.4 | yes | |
| GSM5033994 | 31 | on_treatment | NR | 5 | 6.99 | TE2004-49-atr | 76.2 | yes | |
| GSM5033995 | 31 | resection | NR | 5 | 4.81 | TE2004-50-atr | 43.2 | yes | |
| GSM5033996 | 32 | on_treatment | NR | 5 | 6.39 | TE2004-51-atr | 66.1 | yes | |
| GSM5033997 | 32 | resection | NR | 5 | 6.05 | TE2004-52-atr | 82.8 | yes | |
| GSM5033998 | 33 | baseline | NR | 5 | 6.43 | TE2004-53-atr | 75.5 | yes | |
| GSM5033999 | 33 | on_treatment | NR | 5 | 6.43 | TE2004-54-atr | 56.6 | yes | yes |
| GSM5034000 | 33 | resection | NR | 5 | 5.26 | TE2004-55-atr | 62.7 | yes | yes |
| GSM5034001 | 34 | baseline | R | 5 | 5.47 | TE2004-56-atr | 75.3 | yes | |
| GSM5034002 | 34 | on_treatment | R | 5 | 5.77 | TE2004-57-atr | 58.0 | yes | |
| GSM5034003 | 34 | resection | R | 5 | 5.04 | TE2004-58-atr | 62.1 | yes | yes |
| GSM5034004 | 35 | baseline | NR | 5 | 6.27 | TE2004-59-atr | 70.4 | yes | |
| GSM5034005 | 35 | on_treatment | NR | 5 | 5.61 | TE2004-60-atr | 69.1 | yes | |
| GSM5034006 | 36 | on_treatment | R | 5 | 7.31 | TE2004-61-atr | 45.3 | yes | yes |
| GSM5034007 | 37 | baseline | NR | 5 | 7.21 | TE2004-62-atr | 82.3 | yes | |
| GSM5034008 | 38 | baseline | NR | 5 | 6.24 | TE2004-63-atr | 61.5 | yes | |
| GSM5034009 | 38 | on_treatment | NR | 5 | 5.08 | TE2004-64-atr | 63.2 | yes | yes |
| GSM5034010 | 39 | baseline | R | 5 | 5.95 | TE2004-65-atr | 11.3 | yes | |
| GSM5034011 | 40 | baseline | NR | 5 | 6.21 | TE2004-66-atr | 62.3 | yes | |
| GSM5034012 | 41 | baseline | R | 5 | 7.49 | TE2004-67-atr | 14.0 | yes | |
| GSM5034013 | 42 | baseline | R | 5 | 7.34 | TE2004-68-atr | 63.5 | yes | |
| GSM5034014 | 42 | on_treatment | R | 5 | 6.57 | TE2004-69-atr | 39.2 | yes | |
| GSM5034015 | 43 | baseline | NR | 5 | 6.44 | TE2004-70-atr | 67.7 | yes | |
| GSM5034016 | 43 | on_treatment | NR | 5 | 6.44 | TE2004-71-atr | 36.5 | yes | |
| GSM5034017 | 44 | baseline | NA | 5 | 7.32 | TE2004-72-atr | 62.0 | yes | |
| GSM5034018 | 44 | on_treatment | NA | 5 | 7.96 | TE2004-73-atr | 56.1 | yes | |
| GSM5034019 | 45 | baseline | NR | 5 | 5.72 | TE2004-74-atr | 64.8 | yes | |
| GSM5034020 | 45 | on_treatment | NR | 5 | 7.65 | TE2004-75-atr | 68.8 | yes | |

Timepoint × response (GSMs): baseline 12 R / 20 NR / 3 NA; on_treatment 9 R / 20 NR / 2 NA; resection 2 R / 8 NR / 1 NA.

## Known caveats
- **Repeated measures**: 29 of 40 patients contribute 2-3 samples, and response is patient-level. A pooled R vs NR test pseudo-replicates (01 did this). Use timepoint-specific contrasts with a patient block (as in `02_analysis.qmd`) or one sample per patient (verified audit).
- **Resection = different tissue and selected samples**: `source_name` is perfectly aliased with the resection timepoint. Per GEO, resections were sequenced only when poor response was suspected, which explains the 8 NR vs 2 R. Exclude resections from response contrasts or treat them as their own stratum.
- **GSM5033975 (patient 21, baseline, R)** was missing from the original `samples.csv`, `02_salmon` and `se.rds`. Its single fastq has no `_1` suffix, and the samples.csv builder skipped it. It has now been added to `samples.csv`, but the pipeline has not been re-run (verified audit; local check). Once added, baseline responders go from 11 to 12 (after 01 filters).
- **Missing response**: patients 24, 29 and 44 have no label on any sample (5 GSMs). Patient 3's resection (GSM5033950) is NA while its baseline and on-treatment samples are NR. Response is patient-level, so filling it as NR is defensible (verified audit).
- **Patient numbering**: the IDs run 1-45 with gaps (5, 13, 14, 16, 27 absent), yet GEO covers 40 patients. This matches the 40 enrolled patients, but the meaning of the gaps is not reported.
- **Low mapping rate / possible low-quality libraries**: salmon mapping rates are GSM5033971 3.8% (already a 01 outlier), GSM5033993 10.4%, GSM5034010 11.3% (a baseline R), GSM5034012 14.0% (a baseline R) and GSM5033952 24.8% (a baseline R). Only GSM5033971 is in the 01 outlier list. Check these before use.
- **01 outlier list** (10 samples, chosen by RLE on locus-level counts with an older reference) removes 7 of 31 on-treatment samples, which depletes that stratum disproportionately (verified audit). `02_analysis.qmd` makes the list optional.
- **Depth**: GSM5033982 (pt25, baseline, R) has 1 run and the lowest depth (2.54 Gb). Together with GSM5033975, it carries a different GEO library-ID scheme (AZ… vs TE2004-…), so a sequencing-batch effect is possible.
- **SRA "PAIRED" is misleading**: the second read is a 7 bp index read; treat the data as single-end, reverse-stranded.
- **GEO vs paper**: GEO states hg19 with Gencode v32, which is an internally inconsistent build pairing. The exact responder cutoff (TRG 1-2 vs 3-5/progression) and the week-4 on-treatment exclusion come from a search excerpt of the paper and were not read in the full text. The paper's RNA-seq n per timepoint and per-sample TRG are not available in GEO.
- `doc/GSE183924_Clinical_Data_with_CIBERSORT_analysis_for_GEO.xlsx` belongs to a different series (probably PRJNA762343), not this one (verified audit).

## Key findings of the original study
(Paper abstract unless noted.)
- nCRT + atezolizumab was feasible: 85% completed all atezolizumab cycles, 83% underwent surgery, and 6 patients had immune-related adverse events.
- pCR was 25% (10/40). Response, OS and PFS did not differ significantly from a propensity-matched cohort treated with nCRT alone.
- Responders had higher **baseline** expression of the 6-gene Ayers IFNγ signature than non-responders (P = 0.043). The 6-gene/Ayers attribution comes from GEO and the Thoracic Cancer commentary.
- **On-treatment** non-responders split into two groups: high cytotoxic-lymphocyte (CTL) infiltration with a co-inhibitory checkpoint-high transcriptional profile, or low CTL infiltration.
- Responders' baseline tumours were described as inflamed (checkpoint up-regulation, more CD8+ cells). This comes from secondary summaries (search excerpts), not the full text.
