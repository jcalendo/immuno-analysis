# PRJNA1224435: Baruch/Amit 2025, cutaneous SCC before and after neoadjuvant cemiplimab (FFPE bulk RNA-seq)

- **GEO / SRA / BioProject**: GSE289743 / SRR32362749-SRR32362831 / PRJNA1224435. GEO platform GPL24676 (Illumina NovaSeq 6000). Submitted 2025-02-16, public 2025-08-20. GEO series title: "Cancer-induced nerve injury promotes resistance to anti-PD-1 therapy [RNA-Seq FFPE]". [GEO]
- **Publication**: Baruch EN, Gleber-Netto FO, Nagarajan P, ..., Talbot S, Gross ND, Amit M. *Cancer-induced nerve injury promotes resistance to anti-PD-1 therapy.* Nature 2025. PMID 40836096; DOI [10.1038/s41586-025-09370-8](https://doi.org/10.1038/s41586-025-09370-8); PMCID PMC12406299 (open access). [Europe PMC full text]
- **Disease**: locally advanced (stage II-IVA) cutaneous squamous cell carcinoma (cSCC). [paper Results "Nerve injury dampens anti-PD-1 efficacy"]
- **Treatment / agent**: neoadjuvant cemiplimab (anti-PD-1), 350 mg IV every 3 weeks, 2-4 cycles, then surgery (protocol window study days 75-100). No radiation before anti-PD-1. Adjuvant treatment after surgery at the physician's discretion. [paper Methods; GEO overall design; Supplementary Table 7]
- **Trials**: NCT03565783 (Ferrarotto et al., Clin Cancer Res 2021, pilot phase II, MD Anderson) and NCT04154943 (Gross et al., NEJM 2022, phase II). The GEO overall design names only NCT04154943 and the MD Anderson and Moffitt sites. Which patient was on which trial is not deposited; `number_of_cycles` (2 vs 4) in Supplementary Table 7 may track the trial, but this is not stated. [paper refs 19-20; GEO]
- **Institution(s)**: The University of Texas MD Anderson Cancer Center (lead; GEO contact Moran Amit) and Moffitt Cancer Center. [GEO; paper affiliations]

## Study design

- **Clinical cohort in the paper**: 56 patients from the two trials. 33 responders, 14 non-responders, and 9 patients with 10-50% viable tumour who were excluded a priori. Supplementary Table 7 lists the 47 included patients. [paper Results; Supplementary Table 7]
- **This deposit**: 83 FFPE libraries from 39 of the 47 patients (27 R, 12 NR). All 39 are in Supplementary Table 7 and the response labels agree exactly (R = `CR/MPR`, NR = `PD`). Missing from GEO: P4555, P8240, P3161, P2784, P2876, P8717 (R) and P9642, P5128 (NR). [GEO; Supplementary Table 7]
- **Timepoints** (GEO `sample.collection.time`):
  - `Pre-treatment` (17 libraries, 15 patients): the diagnostic biopsy before cemiplimab.
  - `Post-treatment` (66 libraries, 38 patients): the **surgical resection specimen after neoadjuvant cemiplimab** ("Pathologic response was assessed in the post-treatment surgical specimens"). This is not an on-treatment biopsy. There are 1-4 libraries per patient; the title suffix (`RNA<5 digits>`) is a sample ID that does not encode block, region or order. [GEO overall design; paper Methods]
  - 14 patients have both (R 10, NR 4); 1 is Pre only (P8362, NR); 24 are Post only.
- **Endpoints**: trial primary endpoint pathologic complete response; secondary major pathologic response. [paper Methods; GEO]
- **RNA-seq analyses in the paper**: GSEA of a 46-gene PNI / nerve-injury signature in **pre-treatment** samples, NR vs R (enriched in NR, FDR < 0.01; Fig. 1f), and GO analysis of DEGs (edgeR GLM likelihood-ratio test) in **neoadjuvant-treated (post-treatment)** samples, R vs NR (Fig. 5c, Supplementary Table 6). How multiple post-treatment libraries per patient were handled is not described. The sample allocation is in Extended Data Fig. 1, which we have not seen. [paper Results and Methods]

## Response definition

- **Pathologic, from the resection specimen**: responders have < 10% viable tumour cells in the neoadjuvant-treated surgical specimen (pathologic complete response = 0%, major pathologic response = > 0% to <= 10%); non-responders have > 50% viable tumour. 10-50% were excluded. Re-reviewed by a dermatopathologist; immune-related pathologic response criteria. [paper Results and Methods]
- **GEO `response`**: `Responders` (58 libraries, 27 patients) / `Non-responders` (25 libraries, 12 patients). Constant within patient. In Supplementary Table 7 the same patients are `CR/MPR` and `PD`; "PD" here means > 50% viable tumour, not RECIST progression.
- **Consequence**: response is measured on the post-treatment tissue itself. Post-treatment R specimens are mostly tumour bed (regression, fibrosis, inflammation); NR specimens are mostly tumour. Post R vs NR expression differences are dominated by tumour content.

## Samples and sequencing

| Level | Libraries | Patients | Pre / Post | R / NR (libraries) |
|---|---|---|---|---|
| GEO GSE289743 | 83 GSM | 39 | 17 / 66 | 58 / 25 |
| ENA filereport (`doc/PRJNA1224435_filereport.tsv`) | 83 runs (1 per GSM) | 39 | | |
| Local `samples.csv` | 83 | 39 | 17 / 66 | 58 / 25 |
| `02_analysis.qmd` (Pre duplicates summed) | 81 columns | 39 | 15 / 66 | Pre R 10 / NR 5; Post R 46 / NR 20 |
| `01_analysis.qmd` (summed per patient x visit) | 53 profiles | 39 | 15 / 38 | Pre R 10 / NR 5; Post R 27 / NR 11 |

Post libraries per patient: 1 (20 patients), 2 (10), 3 (6), 4 (2). P8485 (NR) has 4 Post + 1 Pre; P1604 and P1854 (both R) have 2 Pre libraries each.

- **Tissue**: FFPE cSCC tissue (GEO `tissue` / `source_name`, all samples). RNA extracted with the Mag-Bind FFPE DNA/RNA 96 Kit (Omega Bio-Tek); quality by High Sensitivity RNA TapeStation. RIN/DV200 values are not deposited. [GEO extract protocol; paper Methods]
- **Library prep**: KAPA RNA HyperPrep with RiboErase (Roche): **ribosomal depletion of total RNA, stranded (dUTP)**. GEO processing used featureCounts `-s 2` (reverse-stranded), so Salmon should infer ISR. Final library about 430 bp, insert about 200 bp. [GEO; paper Methods]
- **Read layout and length**: paired-end, NovaSeq 6000, 150 PE configuration. `base_count / read_count` = 249-297 (median 275), so the reads were adapter-trimmed before submission (about 2 x 137 bp on average). [ENA; paper Methods]
- **Depth**: 39.9-98.1 M read pairs (median 46.0 M). Target was 40 M per direction. Depth is bimodal (about 40-45 M vs 65-98 M): 12 of 17 Pre libraries but only 23 of 66 Post libraries are > 55 M. This may mean two sequencing runs partly aligned with visit; no run or batch field is deposited. [ENA]
- **Batches**: none deposited. Single protocol and platform.
- **GEO processed data**: STAR 2.7.0f / featureCounts (Subread 1.6.3) gene counts on GENCODE GRCh38. Not used; local counts come from rmskProfiler.

## Metadata available

GEO series matrix (`doc/PRJNA1224435_geo_characteristics.csv`, after `janitor::clean_names()`):

| Column | Levels (n of 83) | Notes |
|---|---|---|
| `gsm` | GSM8797867-GSM8797949 | **join key with `samples.csv$sample` and `colnames(se)`** |
| `title` | `<patient>_RNA<id>` | e.g. `P1065_RNA10143` |
| `ch_patient_id` | 39 patients (P1065-P9445) | **patient ID used in 01/02** |
| `ch_sample_collection_time` | Post-treatment 66, Pre-treatment 17 | visit |
| `ch_response` | Responders 58, Non-responders 25 | patients 27 / 12 |
| `ch_tissue`, `source_name_ch1` | cSCC FFPE tissue samples | constant |
| `platform_id` | GPL24676 | constant |

Supplementary Table 7 (`doc/PRJNA1224435_clinical.csv`, 47 patients; patient-level), for the 39 GEO patients:

| Column | Levels (patients, R / NR) |
|---|---|
| `response` | CR/MPR 27 / PD 12 (identical to GEO) |
| `sex` | Female 2 / 3; Male 25 / 9 |
| `perineural_invasion_status` | PNI neg 22 / 6; PNI pos 5 / 6 |
| `number_of_cycles` | 2: 22 / 10; 3: 0 / 1; 4: 5 / 1 |
| `adjuvant_radiation`, `age_cat`, `t_stage`, `n_stage`, `m_stage`, `recurrence`, `vital_status` | available, not used |

In the Pre set (15 patients) both female patients are NR (0 of 10 R are female).

## Sample table

Sorted by patient, Pre before Post. Pairs = ENA `read_count` (millions); bp/pair = `base_count / read_count`. Response columns: GEO (R/NR) and Supplementary Table 7. All 83 libraries are used in 01/02.

| GSM | SRR | GEO title | Patient | Visit | Resp | Path. response | Sex | PNI | Cycles | Pairs (M) | bp/pair | Notes |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| GSM8797867 | SRR32362831 | P1065_RNA10143 | P1065 | Post | R | CR/MPR | Female | PNI pos | 2 | 76.1 | 290 |  |
| GSM8797868 | SRR32362830 | P1065_RNA22107 | P1065 | Post | R | CR/MPR | Female | PNI pos | 2 | 64.1 | 277 |  |
| GSM8797869 | SRR32362829 | P1065_RNA64053 | P1065 | Post | R | CR/MPR | Female | PNI pos | 2 | 41.3 | 276 |  |
| GSM8797871 | SRR32362826 | P1134_RNA37737 | P1134 | Pre | R | CR/MPR | Male | PNI neg | 2 | 70.5 | 283 |  |
| GSM8797870 | SRR32362828 | P1134_RNA29443 | P1134 | Post | R | CR/MPR | Male | PNI neg | 2 | 43.6 | 259 |  |
| GSM8797873 | SRR32362824 | P1175_RNA62465 | P1175 | Pre | R | CR/MPR | Male | PNI neg | 2 | 74.0 | 276 |  |
| GSM8797872 | SRR32362825 | P1175_RNA54968 | P1175 | Post | R | CR/MPR | Male | PNI neg | 2 | 46.3 | 280 |  |
| GSM8797874 | SRR32362827 | P1175_RNA99644 | P1175 | Post | R | CR/MPR | Male | PNI neg | 2 | 41.7 | 278 |  |
| GSM8797875 | SRR32362823 | P1178_RNA25160 | P1178 | Post | NR | PD | Male | PNI pos | 2 | 60.8 | 270 |  |
| GSM8797876 | SRR32362822 | P1178_RNA58443 | P1178 | Post | NR | PD | Male | PNI pos | 2 | 40.6 | 259 |  |
| GSM8797877 | SRR32362821 | P1178_RNA73171 | P1178 | Post | NR | PD | Male | PNI pos | 2 | 42.7 | 249 |  |
| GSM8797878 | SRR32362820 | P1244_RNA16996 | P1244 | Post | R | CR/MPR | Male | PNI neg | 4 | 46.4 | 268 |  |
| GSM8797879 | SRR32362818 | P1244_RNA25952 | P1244 | Post | R | CR/MPR | Male | PNI neg | 4 | 69.8 | 289 |  |
| GSM8797880 | SRR32362817 | P1244_RNA61590 | P1244 | Post | R | CR/MPR | Male | PNI neg | 4 | 41.3 | 272 |  |
| GSM8797881 | SRR32362816 | P1244_RNA87818 | P1244 | Post | R | CR/MPR | Male | PNI neg | 4 | 42.2 | 249 |  |
| GSM8797882 | SRR32362819 | P1333_RNA87287 | P1333 | Post | R | CR/MPR | Male | PNI neg | 2 | 45.7 | 275 |  |
| GSM8797883 | SRR32362815 | P1381_RNA73526 | P1381 | Post | R | CR/MPR | Male | PNI neg | 4 | 70.1 | 279 |  |
| GSM8797884 | SRR32362814 | P1381_RNA84045 | P1381 | Post | R | CR/MPR | Male | PNI neg | 4 | 67.6 | 272 |  |
| GSM8797885 | SRR32362813 | P1604_RNA19882 | P1604 | Pre | R | CR/MPR | Male | PNI neg | 2 | 79.8 | 284 | 2 Pre libraries: summed (01/02) |
| GSM8797886 | SRR32362812 | P1604_RNA36583 | P1604 | Pre | R | CR/MPR | Male | PNI neg | 2 | 46.0 | 267 | 2 Pre libraries: summed (01/02) |
| GSM8797887 | SRR32362810 | P1604_RNA37864 | P1604 | Post | R | CR/MPR | Male | PNI neg | 2 | 43.4 | 255 |  |
| GSM8797890 | SRR32362811 | P1848_RNA97899 | P1848 | Pre | R | CR/MPR | Male | PNI pos | 2 | 64.5 | 279 |  |
| GSM8797888 | SRR32362809 | P1848_RNA24407 | P1848 | Post | R | CR/MPR | Male | PNI pos | 2 | 42.9 | 259 |  |
| GSM8797889 | SRR32362808 | P1848_RNA44698 | P1848 | Post | R | CR/MPR | Male | PNI pos | 2 | 67.0 | 284 |  |
| GSM8797891 | SRR32362807 | P1854_RNA31645 | P1854 | Pre | R | CR/MPR | Male | PNI neg | 2 | 69.8 | 280 | 2 Pre libraries: summed (01/02) |
| GSM8797893 | SRR32362805 | P1854_RNA97318 | P1854 | Pre | R | CR/MPR | Male | PNI neg | 2 | 93.5 | 290 | 2 Pre libraries: summed (01/02) |
| GSM8797892 | SRR32362806 | P1854_RNA42170 | P1854 | Post | R | CR/MPR | Male | PNI neg | 2 | 40.1 | 266 |  |
| GSM8797894 | SRR32362804 | P2000_RNA50452 | P2000 | Post | R | CR/MPR | Male | PNI pos | 2 | 70.9 | 272 |  |
| GSM8797895 | SRR32362803 | P2000_RNA53397 | P2000 | Post | R | CR/MPR | Male | PNI pos | 2 | 40.7 | 268 |  |
| GSM8797896 | SRR32362802 | P2000_RNA62515 | P2000 | Post | R | CR/MPR | Male | PNI pos | 2 | 40.9 | 276 |  |
| GSM8797899 | SRR32362799 | P2060_RNA77171 | P2060 | Pre | R | CR/MPR | Male | PNI neg | 2 | 84.4 | 285 |  |
| GSM8797897 | SRR32362801 | P2060_RNA57508 | P2060 | Post | R | CR/MPR | Male | PNI neg | 2 | 76.5 | 277 |  |
| GSM8797898 | SRR32362800 | P2060_RNA75355 | P2060 | Post | R | CR/MPR | Male | PNI neg | 2 | 43.9 | 252 |  |
| GSM8797900 | SRR32362798 | P2060_RNA80265 | P2060 | Post | R | CR/MPR | Male | PNI neg | 2 | 39.9 | 268 |  |
| GSM8797901 | SRR32362797 | P2482_RNA14420 | P2482 | Pre | R | CR/MPR | Male | PNI neg | 2 | 41.4 | 283 |  |
| GSM8797902 | SRR32362796 | P2482_RNA46246 | P2482 | Post | R | CR/MPR | Male | PNI neg | 2 | 40.9 | 266 |  |
| GSM8797903 | SRR32362795 | P2687_RNA81791 | P2687 | Post | R | CR/MPR | Female | PNI neg | 2 | 45.9 | 281 |  |
| GSM8797904 | SRR32362794 | P2819_RNA62595 | P2819 | Post | NR | PD | Male | PNI neg | 4 | 41.4 | 249 |  |
| GSM8797905 | SRR32362793 | P3112_RNA35212 | P3112 | Post | R | CR/MPR | Male | PNI neg | 2 | 44.2 | 276 |  |
| GSM8797906 | SRR32362792 | P3112_RNA79212 | P3112 | Post | R | CR/MPR | Male | PNI neg | 2 | 43.3 | 274 |  |
| GSM8797907 | SRR32362791 | P3123_RNA59780 | P3123 | Post | R | CR/MPR | Male | PNI neg | 2 | 40.2 | 255 |  |
| GSM8797908 | SRR32362770 | P3123_RNA62690 | P3123 | Post | R | CR/MPR | Male | PNI neg | 2 | 41.3 | 266 |  |
| GSM8797910 | SRR32362767 | P3544_RNA80675 | P3544 | Pre | R | CR/MPR | Male | PNI neg | 2 | 69.2 | 279 |  |
| GSM8797909 | SRR32362768 | P3544_RNA74317 | P3544 | Post | R | CR/MPR | Male | PNI neg | 2 | 47.6 | 271 |  |
| GSM8797911 | SRR32362766 | P3707_RNA12078 | P3707 | Post | R | CR/MPR | Male | PNI neg | 4 | 42.4 | 277 |  |
| GSM8797912 | SRR32362765 | P3707_RNA19295 | P3707 | Post | R | CR/MPR | Male | PNI neg | 4 | 62.2 | 266 |  |
| GSM8797913 | SRR32362764 | P4272_RNA28803 | P4272 | Post | NR | PD | Male | PNI pos | 2 | 56.0 | 294 |  |
| GSM8797914 | SRR32362763 | P4272_RNA95536 | P4272 | Post | NR | PD | Male | PNI pos | 2 | 40.4 | 281 |  |
| GSM8797915 | SRR32362761 | P4418_RNA17603 | P4418 | Post | R | CR/MPR | Male | PNI neg | 2 | 80.5 | 286 |  |
| GSM8797916 | SRR32362760 | P5665_RNA57331 | P5665 | Post | NR | PD | Male | PNI neg | 2 | 53.2 | 266 |  |
| GSM8797917 | SRR32362759 | P5828_RNA63630 | P5828 | Post | R | CR/MPR | Male | PNI neg | 2 | 42.4 | 296 |  |
| GSM8797918 | SRR32362762 | P5828_RNA65889 | P5828 | Post | R | CR/MPR | Male | PNI neg | 2 | 41.3 | 297 |  |
| GSM8797919 | SRR32362758 | P5828_RNA71762 | P5828 | Post | R | CR/MPR | Male | PNI neg | 2 | 68.7 | 276 |  |
| GSM8797921 | SRR32362756 | P5956_RNA82505 | P5956 | Pre | R | CR/MPR | Male | PNI neg | 2 | 82.2 | 279 |  |
| GSM8797920 | SRR32362757 | P5956_RNA55274 | P5956 | Post | R | CR/MPR | Male | PNI neg | 2 | 72.8 | 284 |  |
| GSM8797922 | SRR32362755 | P6365_RNA30271 | P6365 | Pre | R | CR/MPR | Male | PNI neg | 2 | 41.6 | 267 |  |
| GSM8797923 | SRR32362753 | P6365_RNA58601 | P6365 | Post | R | CR/MPR | Male | PNI neg | 2 | 45.8 | 278 |  |
| GSM8797927 | SRR32362750 | P7043_RNA98766 | P7043 | Pre | NR | PD | Male | PNI pos | 2 | 98.1 | 294 |  |
| GSM8797924 | SRR32362752 | P7043_RNA78744 | P7043 | Post | NR | PD | Male | PNI pos | 2 | 70.0 | 268 |  |
| GSM8797925 | SRR32362751 | P7043_RNA80779 | P7043 | Post | NR | PD | Male | PNI pos | 2 | 65.6 | 276 |  |
| GSM8797926 | SRR32362754 | P7043_RNA91214 | P7043 | Post | NR | PD | Male | PNI pos | 2 | 62.3 | 283 |  |
| GSM8797928 | SRR32362749 | P7396_RNA54891 | P7396 | Post | R | CR/MPR | Male | PNI neg | 2 | 44.2 | 289 |  |
| GSM8797929 | SRR32362790 | P7396_RNA93981 | P7396 | Post | R | CR/MPR | Male | PNI neg | 2 | 43.8 | 270 |  |
| GSM8797930 | SRR32362789 | P7669_RNA15993 | P7669 | Pre | NR | PD | Female | PNI pos | 2 | 50.4 | 281 |  |
| GSM8797931 | SRR32362787 | P7669_RNA25860 | P7669 | Post | NR | PD | Female | PNI pos | 2 | 40.1 | 275 |  |
| GSM8797932 | SRR32362786 | P7982_RNA68251 | P7982 | Post | R | CR/MPR | Male | PNI neg | 4 | 50.3 | 264 |  |
| GSM8797933 | SRR32362785 | P8011_RNA38999 | P8011 | Post | R | CR/MPR | Male | PNI pos | 2 | 56.4 | 273 |  |
| GSM8797934 | SRR32362788 | P8011_RNA92097 | P8011 | Post | R | CR/MPR | Male | PNI pos | 2 | 44.5 | 262 |  |
| GSM8797935 | SRR32362784 | P8073_RNA89714 | P8073 | Post | R | CR/MPR | Male | PNI pos | 4 | 41.3 | 267 |  |
| GSM8797936 | SRR32362783 | P8088_RNA51412 | P8088 | Post | R | CR/MPR | Male | PNI neg | 2 | 56.0 | 271 |  |
| GSM8797937 | SRR32362782 | P8294_RNA74374 | P8294 | Post | NR | PD | Male | PNI pos | 3 | 44.2 | 254 |  |
| GSM8797938 | SRR32362781 | P8362_RNA49996 | P8362 | Pre | NR | PD | Male | PNI neg | 2 | 56.8 | 266 |  |
| GSM8797941 | SRR32362778 | P8485_RNA70944 | P8485 | Pre | NR | PD | Male | PNI pos | 2 | 82.4 | 286 |  |
| GSM8797939 | SRR32362780 | P8485_RNA15819 | P8485 | Post | NR | PD | Male | PNI pos | 2 | 66.3 | 280 |  |
| GSM8797940 | SRR32362779 | P8485_RNA18487 | P8485 | Post | NR | PD | Male | PNI pos | 2 | 41.4 | 250 |  |
| GSM8797942 | SRR32362777 | P8485_RNA75819 | P8485 | Post | NR | PD | Male | PNI pos | 2 | 40.3 | 253 |  |
| GSM8797943 | SRR32362776 | P8485_RNA96265 | P8485 | Post | NR | PD | Male | PNI pos | 2 | 44.2 | 264 |  |
| GSM8797944 | SRR32362774 | P8658_RNA67816 | P8658 | Post | NR | PD | Male | PNI neg | 2 | 43.3 | 261 |  |
| GSM8797945 | SRR32362773 | P8674_RNA53159 | P8674 | Post | NR | PD | Female | PNI neg | 2 | 58.6 | 254 |  |
| GSM8797946 | SRR32362772 | P8860_RNA59223 | P8860 | Post | R | CR/MPR | Male | PNI neg | 2 | 41.3 | 276 |  |
| GSM8797948 | SRR32362771 | P9445_RNA55962 | P9445 | Pre | NR | PD | Female | PNI neg | 2 | 40.8 | 271 |  |
| GSM8797947 | SRR32362775 | P9445_RNA14363 | P9445 | Post | NR | PD | Female | PNI neg | 2 | 66.6 | 278 |  |
| GSM8797949 | SRR32362769 | P9445_RNA66983 | P9445 | Post | NR | PD | Female | PNI neg | 2 | 90.7 | 282 |  |

## Known caveats


## Key findings of the original study

- At baseline, non-responders had more perineural invasion than responders (50% vs 15%, P = 0.012), and neurons in NR tumours had higher ATF3 (nerve-injury marker) expression (P = 0.005). [Fig. 1c-e]
- A 46-gene PNI / nerve-injury signature was enriched in pre-treatment non-responder samples of this cSCC trial cohort (FDR < 0.01) and in pre-treatment non-responders of two melanoma and one gastric cancer anti-PD-1 cohorts (FDR < 0.01 for all). [Fig. 1f-g]
- Direct contact between cancer cells and nerves causes cancer-induced nerve injury (myelin degradation). Injured neurons start an IL-6 and type I interferon inflammatory response that skews the tumour immune microenvironment towards suppression and exhaustion. [Figs. 2-4]
- In post-treatment (resection) bulk RNA-seq, responders upregulated T cell activation (FDR = 0.001) and negative regulation of IL-6 production, while non-responders upregulated IL-10 production and wound-healing pathways. Non-responder resections also had higher PD-1 expression (IHC). [Fig. 5a-c, Supplementary Table 6]
- In mice, denervation, neuronal Atf3 knockout, Ifnar1 knockout or adding IL-6R blockade to anti-PD-1 reversed CINI-driven resistance. [Figs. 4-5]

Sources: paper full text (Europe PMC PMC12406299), Supplementary Table 7 (Nature `41586_2025_9370_MOESM8_ESM.xlsx`, saved as `doc/PRJNA1224435_clinical.csv`), GEO GSE289743 SOFT and GSM records, ENA filereport. Verified directly: all GEO/ENA fields, sample and patient counts, the GEO vs Supplementary Table 7 response match, library protocol. Not verified: Extended Data Fig. 1 (which libraries the authors used for each analysis), what distinguishes multiple Post libraries of one patient, trial membership, RNA quality, and strandedness in the actual fastqs.
