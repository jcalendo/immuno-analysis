# PRJEB25780: Kim 2018, metastatic gastric cancer, salvage pembrolizumab (phase II)

- **ENA / BioProject**: PRJEB25780 / ERP107734 ("Pembrolizumab in metastatic gastric cancer"). Submitter: Samsung Medical Center, Sungkyunkwan University School of Medicine. 188 runs: 78 RNA-seq (analysed here) and 110 WXS (excluded) (`doc/PRJEB25780_filereport.tsv`). Tumor RNA and WXS public 2018-04-08; the 33 normal-tissue RNA runs (ERR3640800-ERR3640832) were added and made public 2019-11-05 (ENA sample XML).
- **Publication**: Kim ST, Cristescu R, Bass AJ, Kim KM, Odegaard JI, Kim K, Liu XQ, Sher X, Jung H, Lee M, Lee S, Park SH, Park JO, Park YS, Lim HY, Lee H, Choi M, Talasaz A, Kang PS, Cheng J, Loboda A, Lee J, Kang WK. *Comprehensive molecular characterization of clinical responses to PD-1 inhibition in metastatic gastric cancer.* Nat Med 2018;24(9):1449-1458. PMID 30013197; DOI [10.1038/s41591-018-0101-z](https://doi.org/10.1038/s41591-018-0101-z). Not open access; no PMC copy.
- **Disease**: metastatic gastric adenocarcinoma, previously treated (salvage setting) (abstract).
- **Treatment / agent**: pembrolizumab (anti-PD-1) monotherapy (abstract).
- **Trial**: prospective single-arm phase II trial at Samsung Medical Center, NCT02589496 (trial number as cited by Cao et al. 2023; not checked against the paper's full text).
- **Institution(s)**: Samsung Medical Center, Seoul (clinical, pathology, sequencing); Merck & Co. (molecular analysis); Dana-Farber; Guardant Health (ctDNA) (PubMed author affiliations).

## Study design

- 61 patients were treated and molecularly characterized (tissue and ctDNA) (abstract). RNA-seq of the **pre-treatment tumor** exists for 45 patients (Supplementary Fig. 2 legend: "PD-L1 mRNA expression and ML data were available in 45 patients"; "the analysis was done using data from 45 patients").
- One tumor per patient. **There are no on-treatment or post-treatment tumor biopsies in the ENA project.** ctDNA was sampled serially but is not in ENA.
- Endpoints: overall response rate (RECIST 1.1), PFS; ctDNA dynamics at 6 weeks predicted response and PFS (abstract).
- **Why 78 RNA runs vs 45 patients (verified)**: 45 runs are tumors (`PB-16-NNN_RNA`, ERR2497987-ERR2498033) and 33 are matched **normal gastric tissue** (`PB-16-NNN-N_RNA`, ERR3640800-ERR3640832; ENA sample description "PB-16-NNN-N Normal data"). Every normal belongs to one of the 45 tumor patients; 12 patients have no normal (PB-16-018, -019, -029, -032, -034, -038, -047, -054, -056, -059, -067, -069). 78 runs = 78 distinct BioSamples = 45 tumors + 33 normals. The WXS part similarly has 55 tumor + 55 normal (`-N_DNA`) runs. Cao et al. 2023 used the normals for a tumor-vs-normal comparison.

## Response definition

- **Criteria**: best overall response (BOR) by RECIST 1.1. The paper reports ORR, i.e. **responders = CR + PR**, non-responders = SD + PD. TIDE and COMPASS use the same split for these 45 patients (12 R / 33 NR). The paper's Supplementary Fig. 2 colours samples as "responders / non-responders" (BOR).
- **Source of per-patient labels (third party)**: the Nature Medicine supplementary PDF (https://static-content.springer.com/esm/art%3A10.1038%2Fs41591-018-0101-z/MediaObjects/41591_2018_101_MOESM1_ESM.pdf) has only an adverse-event table and an MMR/IHC table of a separate MSI cohort keyed by surgical numbers; per-patient response is only in the main-text Fig. 1 heatmap. The table used here is:
  - **Primary**: Cao Q, Xue R, Zhang N. *Th1 cells inducing IFNgamma response improves immunotherapy efficacy in gastric cancer.* Chin J Cancer Res 2023;35(3):299-315, **Table S1 "Clinical information of 45 patients with gastric cancer"** (https://pmc.ncbi.nlm.nih.gov/articles/PMC10334491/, DOI [10.21147/j.issn.1000-9604.2023.03.08](https://doi.org/10.21147/j.issn.1000-9604.2023.03.08)). It lists patient ID (`EP-NN`), the original sequencing ID (`PB-16-NNN`, the ENA alias), MSI by pentaplex PCR, MSI score (WES), mutation load, TCGA subtype, immune signature, pathology and BOR. Third party, open access; not the authors' own table.
  - **Cross-check**: COMPASS compendium `Kim_clinical.tsv` (https://www.immuno-compass.com/download/dataset/clinical/Kim_clinical.tsv), third party. Its sample IDs (`Kim_NatMed_2018-p6NN-ar-NNN`) encode the alias number and the ENA run (e.g. `p602-ar-987` = PB-16-002 / ERR2497987). **All 45 BOR values and all 45 run mappings agree** with Cao et al. and ENA. Sex agrees with ENA BioSample for 44/45 (PB-16-047: F in ENA, Male in COMPASS).
- **Not verified against the authors' Fig. 1**: the paper's heatmap was not read. The totals are consistent with the paper's abstract (all MSI-H and EBV+ RNA-seq patients responded; abstract ORR 85.7% MSI-H, 100% EBV+ in the full 61).
- Saved as `doc/PRJEB25780_kim2018_clinical.csv` (one row per patient; join key `patient` = alias without `_RNA` / `-N_RNA`; also carries the tumor and normal BioSample/run accessions).

## Samples and sequencing

| Level | Runs / samples | Patients | Tumor / normal | Response (tumors; R / NR) |
|---|---|---|---|---|
| ENA RNA-seq (`doc/PRJEB25780_filereport.tsv`) | 78 runs = 78 BioSamples | 45 | 45 / 33 | 12 / 33 |
| Local `samples.csv` | 78 | 45 | 45 / 33 | 12 / 33 |
| `02_analysis.qmd` / `01_analysis.qmd` primary | 45 | 45 | 45 / 0 | 12 / 33 (CR 3, PR 9, SD 15, PD 18) |
| Sensitivity (MSS, EBV-negative) | 35 | 35 | 35 / 0 | 3 / 32 |

- **Library**: "TruSeq RNA Sample Preparation v2" for every RNA run (ENA `library_name`), i.e. **poly-A selected**, Illumina TruSeq v2 is **unstranded**. Salmon `lib_type A` should report IU; not yet checked (pipeline not run). `library_selection` = RANDOM (ENA placeholder).
- **Layout / length**: paired-end, **2 x 100 bp** (`base_count / read_count` = 200 for every run; `read_count` is read pairs).
- **Platform**: Illumina HiSeq 2500 (all runs).
- **Depth**: tumors 14.9-44.6 M read pairs (median 30.1 M); normals 21.4-58.4 M (median 32.7 M). Lowest tumors: PB-16-043 (14.9 M), PB-16-051 (19.1 M).
- **Tissue**: ENA BioSample `tissue_type` = "Gastric" for the tumors; the paper does not say in the abstract whether RNA came from fresh-frozen or FFPE tissue (not verified).
- **Batches**: none deposited. Tumors and normals were deposited 18 months apart; the normals are not used.

## Metadata available

| Field | Source | Levels (tumors, n = 45) | Notes |
|---|---|---|---|
| `run_accession` | ENA | ERR2497987-ERR2498033 | 1 run per sample |
| `sample_accession` | ENA | SAMEA10617xx | = `samples.csv$sample` = `colnames(se)` |
| `sample_alias` | ENA | `PB-16-NNN_RNA`, `PB-16-NNN-N_RNA` | patient key and tumor/normal flag |
| `sex` | ENA BioSample XML (tumors only) | M 32, F 13 | stored as `sex_ena` |
| `bor` | Cao 2023 Table S1 | PD 18, SD 15, PR 9, CR 3 | = COMPASS |
| `response` | derived | NR 33, R 12 | CR + PR vs SD + PD |
| `tcga_subtype` | Cao 2023 Table S1 | GS 20, CIN 16, MSI-H 5, EBV 4 | MSI-H and EBV all R |
| `msi_pentaplex` / `msi_score_wes` | Cao 2023 Table S1 | MSI 6 / High 5 | PB-16-055: MSI by PCR, Low by WES, GS, PD |
| `mutation_load`, `immune_signature`, `pathology` | Cao 2023 Table S1 | categorical | not used in models |
| `ep_id` | Cao 2023 Table S1 | EP-02 ... EP-61 | patient ID in the trial / paper |

Not available per patient: PD-L1 CPS, line of therapy, prior treatment, OS/PFS times, ctDNA.

Response x subtype (tumors): MSI-H R 5; EBV R 4; CIN R 1 / NR 15; GS R 2 / NR 18.

## Sample table

All 78 RNA-seq samples, ordered by patient (tumor first). `BOR / resp` and `subtype` from `doc/PRJEB25780_kim2018_clinical.csv`; `M pairs` = ENA `read_count` / 1e6.

| BioSample | Run | alias | patient | EP ID | tissue | timepoint | BOR / resp | subtype | M pairs | notes |
|---|---|---|---|---|---|---|---|---|---|---|
| SAMEA1061746 | ERR2497987 | PB-16-002_RNA | PB-16-002 | EP-02 | tumor | pre-treatment | PD / NR | CIN | 29.8 |  |
| SAMEA6154920 | ERR3640800 | PB-16-002-N_RNA | PB-16-002 | EP-02 | normal | (normal) | - | - | 35.9 | matched normal; excluded |
| SAMEA1061747 | ERR2497988 | PB-16-003_RNA | PB-16-003 | EP-03 | tumor | pre-treatment | SD / NR | CIN | 34.5 |  |
| SAMEA6154921 | ERR3640801 | PB-16-003-N_RNA | PB-16-003 | EP-03 | normal | (normal) | - | - | 34.7 | matched normal; excluded |
| SAMEA1061748 | ERR2497989 | PB-16-004_RNA | PB-16-004 | EP-04 | tumor | pre-treatment | PD / NR | GS | 39.7 |  |
| SAMEA6154922 | ERR3640802 | PB-16-004-N_RNA | PB-16-004 | EP-04 | normal | (normal) | - | - | 38.1 | matched normal; excluded |
| SAMEA1061749 | ERR2497990 | PB-16-005_RNA | PB-16-005 | EP-05 | tumor | pre-treatment | PR / R | GS | 30.7 |  |
| SAMEA6154923 | ERR3640803 | PB-16-005-N_RNA | PB-16-005 | EP-05 | normal | (normal) | - | - | 30.4 | matched normal; excluded |
| SAMEA1061783 | ERR2497991 | PB-16-018_RNA | PB-16-018 | EP-16 | tumor | pre-treatment | PD / NR | GS | 27.1 |  |
| SAMEA1061767 | ERR2497992 | PB-16-019_RNA | PB-16-019 | EP-23 | tumor | pre-treatment | PR / R | MSI-H | 25.6 | MSI-H; excluded from MSS/EBV-neg sensitivity |
| SAMEA1061779 | ERR2497993 | PB-16-020_RNA | PB-16-020 | EP-19 | tumor | pre-treatment | PR / R | EBV | 28.3 | EBV; excluded from MSS/EBV-neg sensitivity |
| SAMEA6154924 | ERR3640804 | PB-16-020-N_RNA | PB-16-020 | EP-19 | normal | (normal) | - | - | 37.1 | matched normal; excluded |
| SAMEA1061780 | ERR2497994 | PB-16-021_RNA | PB-16-021 | EP-24 | tumor | pre-treatment | PR / R | EBV | 32.5 | EBV; excluded from MSS/EBV-neg sensitivity |
| SAMEA6154925 | ERR3640805 | PB-16-021-N_RNA | PB-16-021 | EP-24 | normal | (normal) | - | - | 33.9 | matched normal; excluded |
| SAMEA1061759 | ERR2497995 | PB-16-022_RNA | PB-16-022 | EP-18 | tumor | pre-treatment | SD / NR | GS | 40.3 |  |
| SAMEA6154926 | ERR3640806 | PB-16-022-N_RNA | PB-16-022 | EP-18 | normal | (normal) | - | - | 34.7 | matched normal; excluded |
| SAMEA1061755 | ERR2498000 | PB-16-023_RNA | PB-16-023 | EP-17 | tumor | pre-treatment | PD / NR | GS | 35.9 |  |
| SAMEA6154927 | ERR3640807 | PB-16-023-N_RNA | PB-16-023 | EP-17 | normal | (normal) | - | - | 34.3 | matched normal; excluded |
| SAMEA1061784 | ERR2497996 | PB-16-024_RNA | PB-16-024 | EP-21 | tumor | pre-treatment | PD / NR | CIN | 44.6 |  |
| SAMEA6154928 | ERR3640808 | PB-16-024-N_RNA | PB-16-024 | EP-21 | normal | (normal) | - | - | 32.7 | matched normal; excluded |
| SAMEA1061771 | ERR2497997 | PB-16-025_RNA | PB-16-025 | EP-20 | tumor | pre-treatment | PD / NR | GS | 31.9 |  |
| SAMEA6154929 | ERR3640809 | PB-16-025-N_RNA | PB-16-025 | EP-20 | normal | (normal) | - | - | 34.4 | matched normal; excluded |
| SAMEA1061757 | ERR2497998 | PB-16-029_RNA | PB-16-029 | EP-28 | tumor | pre-treatment | PD / NR | CIN | 32.8 |  |
| SAMEA1061760 | ERR2497999 | PB-16-030_RNA | PB-16-030 | EP-22 | tumor | pre-treatment | PD / NR | GS | 29.8 |  |
| SAMEA6154930 | ERR3640810 | PB-16-030-N_RNA | PB-16-030 | EP-22 | normal | (normal) | - | - | 35.4 | matched normal; excluded |
| SAMEA1061782 | ERR2498033 | PB-16-031_RNA | PB-16-031 | EP-32 | tumor | pre-treatment | CR / R | CIN | 34.7 |  |
| SAMEA6154952 | ERR3640832 | PB-16-031-N_RNA | PB-16-031 | EP-32 | normal | (normal) | - | - | 45 | matched normal; excluded |
| SAMEA1061766 | ERR2498001 | PB-16-032_RNA | PB-16-032 | EP-25 | tumor | pre-treatment | PD / NR | CIN | 34.2 |  |
| SAMEA1061769 | ERR2498002 | PB-16-034_RNA | PB-16-034 | EP-29 | tumor | pre-treatment | SD / NR | CIN | 29.5 |  |
| SAMEA1061762 | ERR2498003 | PB-16-035_RNA | PB-16-035 | EP-30 | tumor | pre-treatment | PD / NR | CIN | 27.9 |  |
| SAMEA6154931 | ERR3640811 | PB-16-035-N_RNA | PB-16-035 | EP-30 | normal | (normal) | - | - | 30.9 | matched normal; excluded |
| SAMEA1061756 | ERR2498004 | PB-16-037_RNA | PB-16-037 | EP-31 | tumor | pre-treatment | SD / NR | CIN | 24.8 |  |
| SAMEA6154932 | ERR3640812 | PB-16-037-N_RNA | PB-16-037 | EP-31 | normal | (normal) | - | - | 26.6 | matched normal; excluded |
| SAMEA1061775 | ERR2498005 | PB-16-038_RNA | PB-16-038 | EP-39 | tumor | pre-treatment | PR / R | EBV | 26.7 | EBV; excluded from MSS/EBV-neg sensitivity |
| SAMEA1061789 | ERR2498006 | PB-16-039_RNA | PB-16-039 | EP-33 | tumor | pre-treatment | PD / NR | CIN | 27.3 |  |
| SAMEA6154933 | ERR3640813 | PB-16-039-N_RNA | PB-16-039 | EP-33 | normal | (normal) | - | - | 23.2 | matched normal; excluded |
| SAMEA1061792 | ERR2498007 | PB-16-040_RNA | PB-16-040 | EP-34 | tumor | pre-treatment | SD / NR | GS | 33.4 |  |
| SAMEA6154934 | ERR3640814 | PB-16-040-N_RNA | PB-16-040 | EP-34 | normal | (normal) | - | - | 29.1 | matched normal; excluded |
| SAMEA1061776 | ERR2498008 | PB-16-041_RNA | PB-16-041 | EP-37 | tumor | pre-treatment | PD / NR | GS | 27.2 |  |
| SAMEA6154935 | ERR3640815 | PB-16-041-N_RNA | PB-16-041 | EP-37 | normal | (normal) | - | - | 30.3 | matched normal; excluded |
| SAMEA1061785 | ERR2498009 | PB-16-042_RNA | PB-16-042 | EP-35 | tumor | pre-treatment | SD / NR | GS | 30.6 |  |
| SAMEA6154936 | ERR3640816 | PB-16-042-N_RNA | PB-16-042 | EP-35 | normal | (normal) | - | - | 22.6 | matched normal; excluded |
| SAMEA1061751 | ERR2498010 | PB-16-043_RNA | PB-16-043 | EP-38 | tumor | pre-treatment | PD / NR | CIN | 14.9 | low depth |
| SAMEA6154937 | ERR3640817 | PB-16-043-N_RNA | PB-16-043 | EP-38 | normal | (normal) | - | - | 29.6 | matched normal; excluded |
| SAMEA1061772 | ERR2498011 | PB-16-044_RNA | PB-16-044 | EP-40 | tumor | pre-treatment | PR / R | MSI-H | 30.9 | MSI-H; excluded from MSS/EBV-neg sensitivity |
| SAMEA6154938 | ERR3640818 | PB-16-044-N_RNA | PB-16-044 | EP-40 | normal | (normal) | - | - | 21.4 | matched normal; excluded |
| SAMEA1061777 | ERR2498012 | PB-16-045_RNA | PB-16-045 | EP-36 | tumor | pre-treatment | CR / R | MSI-H | 32.3 | MSI-H; excluded from MSS/EBV-neg sensitivity |
| SAMEA6154939 | ERR3640819 | PB-16-045-N_RNA | PB-16-045 | EP-36 | normal | (normal) | - | - | 32.2 | matched normal; excluded |
| SAMEA1061774 | ERR2498013 | PB-16-047_RNA | PB-16-047 | EP-42 | tumor | pre-treatment | SD / NR | GS | 28.8 | sex F in ENA, Male in COMPASS |
| SAMEA1061765 | ERR2498014 | PB-16-048_RNA | PB-16-048 | EP-43 | tumor | pre-treatment | PR / R | MSI-H | 28.2 | MSI-H; excluded from MSS/EBV-neg sensitivity |
| SAMEA6154940 | ERR3640820 | PB-16-048-N_RNA | PB-16-048 | EP-43 | normal | (normal) | - | - | 29.7 | matched normal; excluded |
| SAMEA1061770 | ERR2498015 | PB-16-049_RNA | PB-16-049 | EP-41 | tumor | pre-treatment | SD / NR | CIN | 29.2 |  |
| SAMEA6154941 | ERR3640821 | PB-16-049-N_RNA | PB-16-049 | EP-41 | normal | (normal) | - | - | 33 | matched normal; excluded |
| SAMEA1061786 | ERR2498016 | PB-16-051_RNA | PB-16-051 | EP-44 | tumor | pre-treatment | PD / NR | GS | 19.1 | low depth |
| SAMEA6154942 | ERR3640822 | PB-16-051-N_RNA | PB-16-051 | EP-44 | normal | (normal) | - | - | 31.7 | matched normal; excluded |
| SAMEA1061758 | ERR2498019 | PB-16-052_RNA | PB-16-052 | EP-50 | tumor | pre-treatment | SD / NR | CIN | 26.7 |  |
| SAMEA6154943 | ERR3640823 | PB-16-052-N_RNA | PB-16-052 | EP-50 | normal | (normal) | - | - | 38.5 | matched normal; excluded |
| SAMEA1061753 | ERR2498023 | PB-16-054_RNA | PB-16-054 | EP-47 | tumor | pre-treatment | SD / NR | CIN | 39.1 |  |
| SAMEA1061791 | ERR2498018 | PB-16-055_RNA | PB-16-055 | EP-48 | tumor | pre-treatment | PD / NR | GS | 26.1 | pentaplex MSI, WES MSI low, GS; excluded from sensitivity |
| SAMEA6154944 | ERR3640824 | PB-16-055-N_RNA | PB-16-055 | EP-48 | normal | (normal) | - | - | 27.2 | matched normal; excluded |
| SAMEA1061768 | ERR2498020 | PB-16-056_RNA | PB-16-056 | EP-45 | tumor | pre-treatment | SD / NR | GS | 24.6 |  |
| SAMEA1061764 | ERR2498021 | PB-16-057_RNA | PB-16-057 | EP-46 | tumor | pre-treatment | PD / NR | GS | 25.2 |  |
| SAMEA6154945 | ERR3640825 | PB-16-057-N_RNA | PB-16-057 | EP-46 | normal | (normal) | - | - | 58.4 | matched normal; excluded |
| SAMEA1061763 | ERR2498025 | PB-16-059_RNA | PB-16-059 | EP-54 | tumor | pre-treatment | PR / R | GS | 35.9 |  |
| SAMEA1061761 | ERR2498024 | PB-16-060_RNA | PB-16-060 | EP-53 | tumor | pre-treatment | PD / NR | GS | 39.3 |  |
| SAMEA6154946 | ERR3640826 | PB-16-060-N_RNA | PB-16-060 | EP-53 | normal | (normal) | - | - | 43.7 | matched normal; excluded |
| SAMEA1061788 | ERR2498027 | PB-16-062_RNA | PB-16-062 | EP-57 | tumor | pre-treatment | SD / NR | CIN | 30.1 |  |
| SAMEA6154947 | ERR3640827 | PB-16-062-N_RNA | PB-16-062 | EP-57 | normal | (normal) | - | - | 31.4 | matched normal; excluded |
| SAMEA1061778 | ERR2498028 | PB-16-063_RNA | PB-16-063 | EP-56 | tumor | pre-treatment | PR / R | EBV | 35.1 | EBV; excluded from MSS/EBV-neg sensitivity |
| SAMEA6154948 | ERR3640828 | PB-16-063-N_RNA | PB-16-063 | EP-56 | normal | (normal) | - | - | 35.8 | matched normal; excluded |
| SAMEA1061790 | ERR2498026 | PB-16-064_RNA | PB-16-064 | EP-55 | tumor | pre-treatment | SD / NR | CIN | 38.8 |  |
| SAMEA6154949 | ERR3640829 | PB-16-064-N_RNA | PB-16-064 | EP-55 | normal | (normal) | - | - | 28 | matched normal; excluded |
| SAMEA1061754 | ERR2498029 | PB-16-066_RNA | PB-16-066 | EP-58 | tumor | pre-treatment | SD / NR | GS | 26.2 |  |
| SAMEA6154950 | ERR3640830 | PB-16-066-N_RNA | PB-16-066 | EP-58 | normal | (normal) | - | - | 30.3 | matched normal; excluded |
| SAMEA1061787 | ERR2498030 | PB-16-067_RNA | PB-16-067 | EP-59 | tumor | pre-treatment | PD / NR | GS | 31.4 |  |
| SAMEA1061781 | ERR2498031 | PB-16-068_RNA | PB-16-068 | EP-60 | tumor | pre-treatment | CR / R | MSI-H | 40.1 | MSI-H; excluded from MSS/EBV-neg sensitivity |
| SAMEA6154951 | ERR3640831 | PB-16-068-N_RNA | PB-16-068 | EP-60 | normal | (normal) | - | - | 46.7 | matched normal; excluded |
| SAMEA1061773 | ERR2498032 | PB-16-069_RNA | PB-16-069 | EP-61 | tumor | pre-treatment | SD / NR | GS | 29.5 |  |

## Known caveats

- **MSI-H and EBV+ status confound response almost completely.** All 9 MSI-H/EBV+ tumors are responders (9 of 12 responders) and none of the 33 non-responders are. A responder vs non-responder contrast will largely recover MSI-H/EBV biology (hypermutation, CIMP/EBV-driven methylation, dense immune infiltration), which may itself alter TE expression. 02/01 do not adjust for it (the response effect would rest on 3 responders) and instead run a **sensitivity fit on MSS, EBV-negative tumors only (R 3 vs NR 32)**, which is badly underpowered. Treat the primary R vs NR result as "MSI-H/EBV + response".
- **Response labels are third party** (Cao et al. 2023, cross-checked against COMPASS). The authors' own per-patient table was not obtainable: the Nat Med supplement has none, and the main-text heatmap was not read.
- **33 normals in the same project.** They are excluded from response analyses, but they enable a tumor-vs-normal TE comparison if wanted (33 matched pairs). They were deposited later (2019) and may differ in processing date.
- **PB-16-055** is MSI by pentaplex PCR (Cao Table S1) but low WES MSI score and GS subtype, and a non-responder. It is counted as non-MSI-H in the TCGA subtype but excluded from the MSS/EBV-negative sensitivity set to be conservative.
- **Sex discrepancy** for PB-16-047 (ENA F, COMPASS Male); ENA is used. Sex is not modelled.
- **Low depth**: PB-16-043 (14.9 M pairs) and PB-16-051 (19.1 M) are the shallowest tumors; check voom sample weights.
- Library is unstranded poly-A, so antisense TE transcription cannot be separated.

## Key findings of the original study

- ORR to pembrolizumab was 85.7% in MSI-H and 100% in EBV+ metastatic gastric cancer; the two groups are mutually exclusive (abstract).
- ORR was 50.0% in PD-L1 CPS >= 1% vs 0.0% in PD-L1-negative tumors (n = 55, P < 0.001) (abstract).
- ctDNA changes at 6 weeks predicted response and PFS (abstract).
- In the 45 RNA-seq tumors, immune/IFN-gamma signatures, PD-L1 mRNA and mutational load separated responders from non-responders (Supplementary Fig. 2 legend; details in the main text, not verified here).
- Re-analysis by Cao et al. 2023 found IFN-gamma response genes and Th1-cell signatures enriched in responders.
