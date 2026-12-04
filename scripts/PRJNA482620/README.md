# PRJNA482620: Zhao 2019, recurrent glioblastoma, nivolumab / pembrolizumab (pre and post surgeries)

- **SRA / BioProject**: PRJNA482620 (SRP155030 era; runs SRR8281218-SRR8281251 for RNA-seq). 91 runs: 34 RNA-seq (analysed here) and 57 WXS (excluded) (`doc/PRJNA482620_filereport.tsv`). BioSample attributes in `doc/PRJNA482620_biosample.csv` (biomaterial provider Adam M. Sonabend). No GEO series.
- **Publication**: Zhao J, Chen AX, Gartrell RD, Silverman AM, Aparicio L, Chu T, Bordbar D, Shan D, Samanamud J, Mahajan A, Filip I, Orenbuch R, Goetz M, Yamaguchi JT, Cloney M, Horbinski C, Lukas RV, Raizer J, Rae AI, Yuan J, Canoll P, Bruce JN, Saenger YM, Sims P, Iwamoto FM, Sonabend AM, Rabadan R. *Immune and genomic correlates of response to anti-PD-1 immunotherapy in glioblastoma.* Nat Med 2019;25(3):462-469. PMID 30742119; DOI [10.1038/s41591-019-0349-y](https://doi.org/10.1038/s41591-019-0349-y); PMCID PMC6810613 (author manuscript).
- **Disease**: recurrent glioblastoma (a few non-GBM gliomas in the Northwestern part of Table S1; all 17 RNA-seq patients are GBM).
- **Treatment / agent**: nivolumab or pembrolizumab at recurrence, after standard temozolomide + radiation (paper, Methods). Among the 17 RNA-seq patients: nivolumab 12, pembrolizumab 5 (incl. "Regeneron/pembrolizumab" for patient 103) (Table S1).
- **Trial**: none. Retrospective institutional series (66 patients: Columbia n = 46, Northwestern n = 20; IRB approved) (paper, Methods "Patient selection").
- **Institution(s)**: Columbia University (Rabadan, Sonabend, Iwamoto, Canoll, Bruce labs) and Northwestern University (Sonabend, Lukas, Horbinski). **All RNA-seq is from Columbia patients** (Table S1 `Sequenced? = Yes` for patients 3-104; Northwestern `NU` patients have panel sequencing only).

## Study design

- 66 patients profiled longitudinally "during standard therapy and after treatment with PD-1 inhibitors" (abstract). The paper reports 58 exomes and **38 transcriptomes from 17 patients** (Results, "Genomic Features"); SRA has **34** RNA-seq runs from the same **17** patients (4 transcriptomes are not deposited; e.g. patient 55's post-treatment tumor, which is in the WES evolution analysis, has no RNA run).
- Tissue comes from repeated craniotomies: the initial resection, recurrences before PD-1 blockade, and, for some, surgery after PD-1 start. Table S1 records the order as "Craniotomy, PD1 sequence" (C = craniotomy, P = PD-1 start).
- Patients were included only if a pre-immunotherapy specimen existed (Methods).
- RNA-seq analyses in the paper (Methods "Gene expression analysis"): STAR on GRCh37, featureCounts RPKM, ssGSEA (GSVA) on MSigDB C2/C4/C6/C7; responder vs non-responder gene sets defined by GSVA effect size > 0.8 and t-test P < 0.01, separately before and after therapy (Fig. 3B). Extended Data Figs. 3 and 7 use **12 patients (6 R vs 6 NR)**. MiXCR TCR/BCR clonality on 7 patients with pre and post RNA-seq (2 NR, 5 R; patients 53 and 101 have two post samples).

## Response definition

- Patients were **responders** if at least one held (paper, Results):
  1. tissue resected after PD-1 inhibitor therapy showed grossly only an inflammatory response with very few or no tumor cells (pseudo-progression), or
  2. tumor volume on MRI was stable or shrinking continually for at least 6 months.
- This is **not RECIST/RANO**; Table S1 also has a sparse "Best response to PD1 Inhibitor (RANO)" column (5 of 17 sequenced patients filled; patient 24 is a responder with RANO PD).
- Label: Table S1 column "Response to PD1?" (Yes/No), coded `response` = R / NR. Table S1: 42 patients, R 13 / NR 29 (matches Extended Data Fig. 1: 13 vs 29). **RNA-seq patients: R 10, NR 7.**
- Criterion 1 is read from the post-treatment specimen itself, so **post-treatment R vs NR expression differences are partly built into the label**.
- **Source (authors' table, verified)**: Nature Medicine Supplementary Table 1, `41591_2019_349_MOESM1_ESM.xlsx`, sheet "Table S1" (https://static-content.springer.com/esm/art%3A10.1038%2Fs41591-019-0349-y/MediaObjects/41591_2019_349_MOESM1_ESM.xlsx), downloaded 2026-12-01 from the article page https://www.nature.com/articles/s41591-019-0349-y. Saved tidy as `doc/PRJNA482620_zhao2019_clinical.csv` (one row per patient, all 42 rows; Excel serial dates converted to ISO dates; one unlabelled column dropped). **Join key**: `patient` = BioSample `isolate`. Sheet "Table S2" (somatic mutations) was not used.
- **Third-party cross-check**: COMPASS `Zhao_clinical.tsv` (https://www.immuno-compass.com/download/dataset/clinical/Zhao_clinical.tsv) lists 25 "Pre" runs with the same R/NR for every patient. It labels patient 103's only run (SRR8281239, 5112-NL-AS, surgery 2016-11-22) as Pre, but that surgery is 260 days **after** the Table S1 PD-1 start (2016-03-07) and Table S1 gives patient 103 the sequence "C, P, C"; it is treated as post here.

## Samples and sequencing

| Level | Libraries | Surgeries | Patients | pre / post libraries | R / NR patients |
|---|---|---|---|---|---|
| Paper | 38 transcriptomes | - | 17 | - | - |
| SRA RNA-seq / `samples.csv` | 34 | 32 | 17 | 24 / 10 | 10 / 7 |
| After `sumTechReps()` (02 / 01, all) | 32 | 32 | 17 | 24 / 8 | 10 / 7 |
| Primary (closest pre-treatment surgery) | 15 | 15 | 15 | 15 / 0 | 8 / 7 |
| Post-treatment (one per patient) | 8 | 8 | 8 | 0 / 8 | 6 / 2 |
| Patients with both pre and post | - | - | 6 | - | 4 (100, 101, 102, 104) / 2 (20, 53) |

- **Timepoint** is derived: BioSample `Date of Surgery` vs Table S1 "Date started PD1 Inhibitor". No surgery falls on the start date. Pre-treatment surgeries lie 14-1210 days before PD-1 start (closest per patient: 14-1210 days, median 188); post-treatment 92-377 days after.
- **Multi-region**: 4760-D1 / 4760-D2 (patient 53) and 4943-A1 / 4943-B (patient 101) share a surgery date and are labelled "biological replicate 1/2" in BioSample. They are summed per surgery.
- **Library**: not described in the paper or SRA (`library_selection` RANDOM, `library_source` GENOMIC, both placeholder-like). Poly-A vs total RNA and strandedness are unknown; Salmon `lib_type A` will report it once run.
- **Layout / length**: paired-end, **2 x 100 bp** (`base_count / read_count` = 200 for every run).
- **Platform**: Illumina HiSeq 2000 (all runs).
- **Depth**: 30.1-31.2 M read pairs for every run (very uniform; possibly downsampled before submission, not verified).
- **Tissue**: BioSample `tissue` = Brain. FFPE vs frozen for RNA is not stated (qmIF used FFPE).
- **Batches**: none deposited. Surgeries span 2012-2016, so storage time varies with timepoint (older samples are pre-treatment).

## Metadata available

| Field | Source | Levels (34 libraries) | Notes |
|---|---|---|---|
| `run` | SRA | SRR8281218-SRR8281251 | 1 run per BioSample |
| `biosample` | BioSample | SAMN097097xx | = `samples.csv$sample` = `colnames(se)` |
| `sample_alias` | BioSample | e.g. `4975-NL-AS`, `4757-C1`, `3948` | specimen / block ID; not the patient |
| `isolate` | BioSample | 17 patients | = paper patient number (join key) |
| `Date of Surgery` | BioSample | 2012-05-09 to 2016-12-08 | defines timepoint |
| `replicate` | BioSample | "biological replicate 1/2" for 4 libraries | multi-region, same surgery |
| `sex`, `age` | BioSample | M 18 / F 16 libraries; age 31-70 | patient-level, = Table S1 |
| `response` | Table S1 | R 10 / NR 7 patients | see above |
| PD-1 start date, agent, steroids at start, concurrent bevacizumab / re-irradiation, prior recurrences, PFS, OS | Table S1 | patient level | in `doc/PRJNA482620_zhao2019_clinical.csv` |

Not available: IDH1 / PTEN / MGMT per sample in a tidy form (mutations are in Table S2 for the WES samples), tumor purity, library chemistry.

## Sample table

All 34 RNA-seq libraries, ordered by patient then surgery date. Timepoint = surgery date relative to PD-1 start (days). `M pairs` = SRA `read_count` / 1e6.

| BioSample | Run | alias | patient | surgery | PD-1 start | timepoint | response | M pairs | notes |
|---|---|---|---|---|---|---|---|---|---|
| SAMN09709756 | SRR8281231 | 4359-NL-AS | 3 | 2015-01-29 | 2015-08-11 | pre (-194 d) | R | 30.2 |  |
| SAMN09709757 | SRR8281228 | 4556-NL-AS | 3 | 2015-07-07 | 2015-08-11 | pre (-35 d) | R | 30.2 | primary (closest pre) |
| SAMN09709730 | SRR8281224 | 3986-NL-AS | 13 | 2014-02-19 | 2016-02-22 | pre (-733 d) | NR | 30.2 |  |
| SAMN09709731 | SRR8281225 | 4500-NL-AS | 13 | 2015-05-29 | 2016-02-22 | pre (-269 d) | NR | 30.2 |  |
| SAMN09709732 | SRR8281222 | 4688-NL-AS | 13 | 2015-11-13 | 2016-02-22 | pre (-101 d) | NR | 31.2 | primary (closest pre) |
| SAMN09709738 | SRR8281221 | 4174-NL-AS | 20 | 2014-08-11 | 2016-03-11 | pre (-578 d) | NR | 30.2 |  |
| SAMN09709739 | SRR8281218 | 4790-NL-AS | 20 | 2016-02-16 | 2016-03-11 | pre (-24 d) | NR | 31.1 | primary (closest pre) |
| SAMN09709740 | SRR8281219 | 4975-NL-AS | 20 | 2016-07-18 | 2016-03-11 | post (+129 d) | NR | 30.2 |  |
| SAMN09709734 | SRR8281223 | 4589-NL-AS | 21 | 2015-08-11 | 2016-04-04 | pre (-237 d) | NR | 30.2 |  |
| SAMN09709736 | SRR8281220 | 4757-C1 | 21 | 2016-01-20 | 2016-04-04 | pre (-75 d) | NR | 30.3 | primary (closest pre) |
| SAMN09709759 | SRR8281229 | 3387-NL-AS | 24 | 2012-05-09 | 2015-09-01 | pre (-1210 d) | R | 30.5 | primary (closest pre) |
| SAMN09709763 | SRR8281249 | 4419-B1 | 25 | 2015-03-24 | 2016-01-05 | pre (-287 d) | R | 31.1 | primary (closest pre) |
| SAMN09709747 | SRR8281237 | 3749-NL-AS | 46 | 2013-06-24 | 2016-03-02 | pre (-982 d) | NR | 30.3 |  |
| SAMN09709748 | SRR8281234 | 3952-NL-AS | 46 | 2014-01-21 | 2016-03-02 | pre (-771 d) | NR | 30.3 | primary (closest pre) |
| SAMN09709742 | SRR8281226 | 3981-NL-AS | 53 | 2014-02-13 | 2015-10-20 | pre (-614 d) | NR | 30.1 | primary (closest pre) |
| SAMN09709745 | SRR8281236 | 4760-D1 | 53 | 2016-01-20 | 2015-10-20 | post (+92 d) | NR | 30.2 | multi-region (biological replicate 2); summed per surgery |
| SAMN09709744 | SRR8281227 | 4760-D2 | 53 | 2016-01-20 | 2015-10-20 | post (+92 d) | NR | 30.2 | multi-region (biological replicate 1); summed per surgery |
| SAMN09709766 | SRR8281248 | 4126-NL-AS | 55 | 2014-06-18 | 2015-04-14 | pre (-300 d) | R | 30.2 |  |
| SAMN09709767 | SRR8281247 | 4239-B3 | 55 | 2014-10-08 | 2015-04-14 | pre (-188 d) | R | 30.2 | primary (closest pre) |
| SAMN09709753 | SRR8281233 | 4341-D3 | 56 | 2015-01-14 | 2015-11-18 | pre (-308 d) | NR | 30.3 |  |
| SAMN09709754 | SRR8281230 | 4680-A1 | 56 | 2015-11-04 | 2015-11-18 | pre (-14 d) | NR | 30.2 | primary (closest pre) |
| SAMN09709750 | SRR8281235 | 4482-D1 | 69 | 2015-05-18 | 2016-01-22 | pre (-249 d) | NR | 30.2 |  |
| SAMN09709751 | SRR8281232 | 4744-NL-AS | 69 | 2016-01-06 | 2016-01-22 | pre (-16 d) | NR | 30.2 | primary (closest pre) |
| SAMN09709771 | SRR8281246 | 4767-D2 | 71 | 2016-01-27 | 2015-09-24 | post (+125 d) | R | 30.3 |  |
| SAMN09709773 | SRR8281245 | 4595-G1 | 100 | 2015-08-19 | 2015-09-18 | pre (-30 d) | R | 30.2 | primary (closest pre) |
| SAMN09709774 | SRR8281244 | 4956-NL-AS | 100 | 2016-07-05 | 2015-09-18 | post (+291 d) | R | 30.2 |  |
| SAMN09709776 | SRR8281243 | 3542-NL-AS | 101 | 2012-11-27 | 2015-07-27 | pre (-972 d) | R | 30.3 | primary (closest pre) |
| SAMN09709778 | SRR8281251 | 4943-A1 | 101 | 2016-06-15 | 2015-07-27 | post (+324 d) | R | 30.2 | multi-region (biological replicate 2); summed per surgery |
| SAMN09709777 | SRR8281242 | 4943-B | 101 | 2016-06-15 | 2015-07-27 | post (+324 d) | R | 30.2 | multi-region (biological replicate 1); summed per surgery |
| SAMN09709780 | SRR8281250 | 4443-NL-AS | 102 | 2015-04-13 | 2015-10-20 | pre (-190 d) | R | 30.2 | primary (closest pre) |
| SAMN09709781 | SRR8281238 | 5094-NL-AS | 102 | 2016-10-31 | 2015-10-20 | post (+377 d) | R | 30.2 |  |
| SAMN09709783 | SRR8281239 | 5112-NL-AS | 103 | 2016-11-22 | 2016-03-07 | post (+260 d) | R | 30.1 |  |
| SAMN09709784 | SRR8281240 | 3948 | 104 | 2014-01-15 | 2016-07-19 | pre (-916 d) | R | 30.1 | primary (closest pre) |
| SAMN09709785 | SRR8281241 | 5128 | 104 | 2016-12-08 | 2016-07-19 | post (+142 d) | R | 30.1 |  |

## Known caveats

- **Response is not RECIST** and is partly defined from post-treatment histology (criterion 1). Post-treatment R vs NR contrasts are descriptive and partly circular; only 2 non-responders (20, 53) have post-treatment RNA.
- **Pre-treatment tissue is often old.** For several patients the only or closest pre-treatment specimen is the initial resection years before PD-1 (patient 24: 1210 days; 101: 972; 104: 916; 46: 771; 53: 614). Those tumors predate re-irradiation, further chemotherapy and recurrence, so they are an imperfect baseline. The primary set uses the closest pre surgery; the all-surgery blocked contrast is a sensitivity check.
- **Small n**: primary 8 R vs 7 NR. Patient-level covariates (agent, steroids at PD-1 start in 7/15, concurrent bevacizumab in 6/17, re-irradiation, age, sex) are unbalanced and cannot be modelled.
- **Table S1 vs dates**: patient 101 has the sequence "C, P" but two post-treatment libraries (2016-06-15); the paper's Methods confirm two post samples for 101, so the sequence string is incomplete. All other patients' pre/post counts are consistent with their sequence strings.
- **COMPASS mislabels patient 103's sample as Pre** (see Response definition).
- **4 transcriptomes reported in the paper are not in SRA** (38 vs 34).
- **Multi-region pairs** (patients 53, 101) are summed per surgery, so post-treatment heterogeneity is not modelled.
- **Library prep is unknown**; SRA `library_source` = GENOMIC is likely a submission error for RNA-seq.
- **No overlap with PRJNA498500** (Cloughesy 2019, GSE121810): that is the NCT02852655 trial at Dana-Farber, Huntsman, MD Anderson, MGH, MSKCC, UCLA and UCSF, randomized Oct 2016-Sep 2017, one resection per patient. Zhao's RNA-seq patients are all Columbia, with surgeries 2012-2016 and PD-1 starts 2015-04 to 2016-07 (outside a clinical trial). No shared patients are possible.

## Key findings of the original study

- Responders (13/42) had longer survival after PD-1 start (median 15.5 vs 5.7 months, all patients; 14.3 vs 10.1 months excluding those surviving < 6 months) (Results, Fig. 1D, Extended Data Fig. 1).
- Mutation burden and neoantigen load were not higher in responders (Extended Data Fig. 2).
- PTEN mutations were enriched in non-responders (23/32 vs 3/13 IDH-wild-type) and associated with immunosuppressive (Treg/FOXP3-like) expression signatures; MAPK pathway (BRAF, PTPN11) mutations were enriched in responders (Fig. 2B).
- Responders showed branched tumor evolution with loss of neoantigen-bearing clones; non-responders followed linear evolution (Fig. 2D-F).
- Before treatment, Treg-related gene sets were higher in non-responders; after treatment, immunosuppression gene sets (FOXP3, STAT3) were higher in responders (Fig. 3B). Non-responders had a larger increase in T- and B-cell clonal diversity after therapy (Fig. 3A).
