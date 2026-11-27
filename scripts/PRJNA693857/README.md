# PRJNA693857: MSKCC ipilimumab-treated metastatic melanoma, bulk RNA-seq (unpaired pre/post biopsies)

- **GEO / SRA / BioProject**: GSE165278 / SRP302761 / PRJNA693857. GPL16791 (Illumina HiSeq 2500), 22 GSMs (GSM5029344-GSM5029365), 149 SRA runs. GEO public 2021-03-08.
- **Publication**: Zappasodi R, Serganova I, Cohen IJ, ... Wolchok JD, Merghoub T. CTLA-4 blockade drives loss of T<sub>reg</sub> stability in glycolysis-low tumours. *Nature* 2021;591(7851):652-658. PMID 33588426; DOI [10.1038/s41586-021-03326-4](https://doi.org/10.1038/s41586-021-03326-4); PMCID PMC8057670.
  - Zappasodi re-uses these RNA-seq data and says they come from "our previously published analyses" (Methods, "RNA sequencing analyses"; refs 9, 10):
    - Ref 9: Chiappinelli KB et al., *Cell* 2015;162:974-986, PMID 26317466, DOI [10.1016/j.cell.2015.07.011](https://doi.org/10.1016/j.cell.2015.07.011). This is also the paper GEO's processing text cites.
    - Ref 10: Nathanson T et al., *Cancer Immunol Res* 2017;5:84-91, PMID 27956380, DOI [10.1158/2326-6066.CIR-16-0019](https://doi.org/10.1158/2326-6066.CIR-16-0019), PMC5253347. This is the Hammerlab reanalysis that first described this 24-sample RNA-seq set.
  - All three use the clinical cohort of Snyder A et al., *NEJM* 2014;371:2189-2199, PMID 25409260, DOI [10.1056/NEJMoa1406498](https://doi.org/10.1056/NEJMoa1406498), PMC4315319. Zappasodi does not cite it directly.
- **Disease**: advanced/metastatic melanoma (stage M1b/M1c for these 21 patients, per Hammerlab `cohort.csv`). Primary type is cutaneous, acral or unknown.
- **Treatment / agent**: ipilimumab (anti-CTLA-4).
  - Dose for these 21 patients: 3 or 10 mg/kg, 2-34 doses.
  - One patient also received dacarbazine (SD0346) and one vemurafenib (SD2051) (Hammerlab `cohort.csv`, "Ipi dosing" column).
  - The wider Snyder cohort includes tremelimumab patients, but none of the patients in this GEO series.
- **Trial**: not reported. No NCT ID appears in GEO, Zappasodi, Nathanson or Snyder 2014 (main text). These were MSKCC patients sampled under institutional IRB protocols (Nathanson, Methods "Patient Samples").
- **Institution(s)**: Memorial Sloan Kettering Cancer Center (GEO contact; Wolchok/Merghoub lab). Libraries were made and sequenced at the New York Genome Center (GEO extract protocol; Nathanson, Methods "RNA-Seq").

## Study design

- **Cohort**: 22 melanoma tumour samples from 21 patients (GEO). Zappasodi says only "22 human melanoma samples (n=7, before ipilimumab; n=15, after ipilimumab)" (Methods) and does not give a patient count. The count of 21 comes from the GEO titles: SD6336 appears twice.
- **Origin**: the samples are a subset of the 64-patient MSKCC exome cohort (Snyder 2014). Nathanson added RNA-seq for "24 samples from the 64-sample set that had sufficient tissue for RNA isolation" (Nathanson, Methods "RNA-Seq"); 9 were pre-treatment and 15 post-treatment (Nathanson, Results).
- **Timing**:
  - "Pre ipilimumab" means the biopsy was taken before CTLA-4 blockade started. "Post ipilimumab" means it was taken after treatment started (Nathanson, Methods; GEO `treatment`).
  - Exact days from treatment start to biopsy: not reported.
  - Pre and post samples come from **different patients**. No patient has both a pre and a post sample.
  - Snyder notes that some post-treatment samples were resections of "an isolated stable or nonresponding lesion" during CTLA-4 blockade (Snyder, Results).
- **Endpoints**:
  - Zappasodi: correlation between glycolysis-gene expression and immune-infiltrate scores (CIBERSORT LM22 mean z-scores) at baseline and after ipilimumab (Fig. 1a; Extended Data Fig. 1e,f). Zappasodi does not analyse response.
  - Source studies: clinical benefit (definitions below), plus OS and mutation/neoantigen burden.

## Response definition

- **Zappasodi 2021**: does not use response at all in the human data.
- **Snyder 2014 (cohort definition)**:
  - Long-term clinical benefit = "radiographic evidence of freedom from disease or evidence of a stable or decreased volume of disease for more than 6 months".
  - No benefit = "tumor growth on every CT scan after initiation" (no benefit) or "clinical benefit lasting 6 months or less" (minimal benefit).
- **Nathanson 2017 (the RNA-seq set; source of the `Benefit` column used below)**:
  - Clinical benefit = "progression-free survival lasting for greater than 24 weeks after initiation of therapy".
  - Nine "discordant lesions" exist where overall patient benefit did not match the progression of the lesion that was sampled. Of the 24 RNA-seq tumours, one post-treatment lesion was discordant. Nathanson does not say which one.
- **Chiappinelli 2015**: durable benefit = CR, PR, or PFS > 6 months, "as previously described (Snyder et al., 2014)" (Fig. 7 legend).
- **What the CR/NR/SD title prefix means**:
  - Response is encoded only in the GEO `Sample_title` (e.g. `CR1509`), which also appears in the FASTQ names in `samples.csv`. The run table has no response column.
  - The prefixes are the Snyder/Hammerlab patient IDs (Snyder Table S3 uses the same IDs, e.g. SD7357, NR9521, NR4631). They look like a best-response category, but **no source checked defines them**.
  - **The prefix is not the benefit label**:
    - SD patients are split: 3 benefit, 4 no benefit.
    - CR7623 has `Benefit = False` in Hammerlab `cohort.csv` despite a 47-week response duration. It may be the discordant lesion, but that is unconfirmed.
    - Snyder lists SD7357 in the "minimal or no benefit" group.
  - **Do not collapse SD into benefit or into non-benefit. Use the `Benefit` column from Hammerlab `cohort.csv`.**
- **Benefit by sample** (Hammerlab `cohort.csv`, Online Data File 1 of Nathanson):
  - Pre: 2 benefit / 5 no benefit.
  - Post: 5 benefit samples (4 patients) / 10 no benefit.
  - Nathanson's pre-treatment RNA set had 4 benefit / 5 no benefit. The two pre-treatment benefit samples missing from GEO (CR6126, LSD0167) account for the difference.
- **GEO / run-table fields**:
  - `treatment` = pre ipilimumab / post ipilimumab.
  - `biosite` = cutaneous / acral / unknown. This matches the "Primary Melanoma type" column in Hammerlab `cohort.csv` for all 22 samples, so it is the **primary melanoma subtype, not the anatomical biopsy site**. NR4949, SD6494 and SD7357 are "unknown" in both.

## Samples and sequencing

- **Counts**:
  - GEO: 22 GSMs. SRA run table (`doc/PRJNA693857_SraRunTable.csv`): 149 runs for 22 GSMs. `samples.csv`: 149 runs for 22 GSMs.
  - `se.rds`: 22 columns, named GSM5029344..GSM5029365 (prior audit, verifier-confirmed). One-to-one match with no NAs after alignment.
  - Runs per sample: 18 samples have 8 runs each; GSM5029347, GSM5029350 and GSM5029351 have 1 run each; GSM5029352 has 2 runs.
- **Tissue**:
  - "Melanoma tumor" / "human melanoma tumor biopsies" (GEO).
  - Fresh-frozen vs FFPE: **not reported** in GEO, Zappasodi, Nathanson or Snyder 2014. RNA was co-extracted with DNA using the QIAGEN AllPrep DNA/RNA Mini Kit (GEO).
- **Library**:
  - 2 µg total RNA → Illumina TruSeq mRNA-Seq (poly-A) (GEO). Nathanson specifies "TruSeq mRNA library kit (v2)", which is **unstranded**. This fits the `hasUnstranded*` exon filter in `01_analysis.qmd`.
  - The "TruSeq Stranded mRNA / HiSeq 4000 PE50" text in Zappasodi Methods describes the mouse 4T1 samples only.
- **Layout / platform**: paired-end 2×50 bp, HiSeq 2500 high-output mode, NYGC (GEO). Run table: PAIRED, AvgSpotLen 100, cDNA, TRANSCRIPTOMIC.
- **Depth**:
  - 4.72-8.55 Gb per sample, i.e. about 47-85 M read pairs (run table `Bases`).
  - Nathanson reports 47-60 M reads per sample. The three single-run samples (about 85 M pairs each) are above that range.
- **Processing on GEO**:
  - Pipeline: STAR to hg19, then featureCounts with GENCODE v19, "as reported in Chiappinelli et al., Cell 2015".
  - The only supplementary file is `GSE165278_TPM_original_23k_genes.xlsx`, a TPM matrix rather than counts. Nathanson's own quantification (Cufflinks FPKM) is in Hammerlab `files/cufflinks.tar.gz`.
- **Batches**:
  - The extraction and processing text is identical for all 22 GSMs (GEO).
  - Run structure differs: the 4 samples with 1-2 runs (GSM5029347, GSM5029350, GSM5029351, GSM5029352) are all post-treatment NR and deeper. This may be a separate sequencing batch; it is not documented anywhere.

## Metadata available

From `doc/PRJNA693857_SraRunTable.csv` after `janitor::clean_names()`. Counts are per sample (n = 22).

| column | levels (n samples) | notes |
|---|---|---|
| `geo_accession_exp` | GSM5029344-GSM5029365 | sample key; matches `colnames(se)` |
| `bio_sample` | SAMN17486967-SAMN17486989 | 22 values; SAMN17486972 is not used |
| `treatment` | post ipilimumab (15), pre ipilimumab (7) | between-patient contrast |
| `biosite` | cutaneous (16), acral (3), `""` (3) | `""` = GEO "unknown" (GSM5029349/57/58, all post); primary melanoma type |
| `gender` | female (11), male (11) | GEO: F/M |
| `age` | 39-79 (median 60) | matches Hammerlab `cohort.csv` |
| `tissue`, `source_name` | Melanoma tumor (22) | uninformative |
| `instrument` / `library_layout` / `avg_spot_len` | HiSeq 2500 / PAIRED / 100 (22) | constant |

Not in the run table:
- **Patient ID and prefix (CR/NR/SD)**: parse them from the FASTQ basename in `samples.csv` with the regex `^SRR\d+_GSM\d+_(.*)_Homo_sapiens`.
- **Benefit, M stage, BRAF/NRAS, OS, dosing**: these come only from Hammerlab `cohort.csv` (https://github.com/hammerlab/melanoma-reanalysis/blob/master/files/cohort.csv). Join on the 4-digit patient number.

## Sample table

Sources for the columns:
- GSM, title, timepoint, biosite, sex and age come from GEO and the run table. Runs and Gb are summed from the run table.
- Benefit, M stage, ipilimumab dose (mg/kg × doses), response duration (weeks) and BRAF/NRAS come from Hammerlab `cohort.csv`.
- Hammerlab RNA-seq ID (MSK_ID) comes from Hammerlab `cufflinks.csv`.

| GSM | title | patient | prefix | timepoint | benefit | biosite | sex | age | M | ipi | resp. wk | BRAF/NRAS | runs | Gb | Hammerlab MSK_ID |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| GSM5029344 | CR1509 | 1509 | CR | post | TRUE | cutaneous | F | 54 | M1c | 10×14 | 72 | BRAF V600E | 8 | 5.06 | SK_MEL_551AT |
| GSM5029345 | CR7623 | 7623 | CR | post | **FALSE** | cutaneous | M | 62 | M1c | 10×17 | 47 | WT | 8 | 5.57 | SK_MEL_445T |
| GSM5029346 | CR9699.1 | 9699 | CR | post | TRUE | cutaneous | M | 70 | M1c | 10×19 | 52 | BRAF V600K | 8 | 6.01 | SK_MEL_545T |
| GSM5029347 | NR4631 | 4631 | NR | post | FALSE | cutaneous | M | 59 | M1c | 3×4 | 13 | WT | 1 | 8.52 | SK_MEL_540 |
| GSM5029348 | NR4810 | 4810 | NR | post | FALSE | cutaneous | F | 48 | M1c | 3×4 | 12 | BRAF V600E | 8 | 5.25 | SK_MEL_526T |
| GSM5029349 | NR4949 | 4949 | NR | post | FALSE | unknown (`""`) | F | 79 | M1c | 10×4 | 23 | NRAS Q61R | 8 | 5.24 | SK_MEL_301T |
| GSM5029350 | NR9449 | 9449 | NR | post | FALSE | cutaneous | F | 64 | M1c | 3×4 | 10 | NRAS Q61R | 1 | 8.52 | SK_MEL_574 |
| GSM5029351 | NR9521 | 9521 | NR | post | FALSE | cutaneous | M | 74 | M1b | 3×4 | 12 | NRAS Q61L | 1 | 8.55 | SK_MEL_566_1 |
| GSM5029352 | NR9705 | 9705 | NR | post | FALSE | acral | F | 63 | M1c | 3×4 | 29 | BRAF V600E | 2 | 6.99 | SK_MEL_641_1 |
| GSM5029353 | SD0346 | 0346 | SD | post | TRUE | cutaneous | F | 43 | M1b | 10×3 + dacarbazine | 68 | NRAS Q61K | 8 | 5.10 | SK_MEL_455T |
| GSM5029354 | SD5038 | 5038 | SD | post | FALSE | cutaneous | M | 55 | M1c | 10×9 | 24 | NRAS Q61L | 8 | 4.90 | SK_MEL_321AT |
| GSM5029355 | SD6336.1 | 6336 | SD | post | TRUE | cutaneous | M | 53 | M1c | 10×34 | 361 | BRAF V600E | 8 | 5.45 | (not in Hammerlab set?) |
| GSM5029356 | SD6336.2 | 6336 | SD | post | TRUE | cutaneous | M | 53 | M1c | 10×34 | 361 | BRAF V600E | 8 | 5.02 | SK_MEL_598_2T (?) |
| GSM5029357 | SD6494.2 | 6494 | SD | post | FALSE | unknown (`""`) | F | 63 | M1c | 3×2 | 13 | WT | 8 | 4.72 | SK_MEL_560_2T |
| GSM5029358 | SD7357.1 | 7357 | SD | post | FALSE | unknown (`""`) | F | 50 | M1c | 3×4 | 21 | BRAF P367L | 8 | 4.85 | SK_MEL_581_1T |
| GSM5029359 | NR1867 | 1867 | NR | pre | FALSE | acral | M | 68 | M1c | 3×4 | 23 | NRAS G12C | 8 | 5.35 | SK_MEL_337T |
| GSM5029360 | NR3549 | 3549 | NR | pre | FALSE | cutaneous | M | 50 | M1c | 10×3 | 16 | NRAS Q61K | 8 | 4.86 | SK_MEL_381T |
| GSM5029361 | NR5784 | 5784 | NR | pre | FALSE | cutaneous | F | 58 | M1c | 10×4 | 11 | WT | 8 | 5.43 | SK_MEL_394T |
| GSM5029362 | NR8727 | 8727 | NR | pre | FALSE | cutaneous | M | 69 | M1c | 3×4 | 13 | WT | 8 | 5.35 | SK_MEL_430T |
| GSM5029363 | SD1494.1 | 1494 | SD | pre | TRUE | cutaneous | M | 70 | M1c | 3×4 | 51 | BRAF V600E | 8 | 5.66 | SK_MEL_539T |
| GSM5029364 | SD2051 | 2051 | SD | pre | FALSE | acral | F | 61 | M1c | 3×5 + vemurafenib | 16 | BRAF V600E | 8 | 5.34 | SK_MEL_311AT |
| GSM5029365 | SD2056 | 2056 | SD | pre | TRUE | cutaneous | F | 39 | M1b | 10×17 | 208 | NRAS Q61K | 8 | 5.09 | SK_MEL_351T |

Totals:
- Pre: 7 samples, 2 benefit / 5 no benefit, prefixes 0 CR / 4 NR / 3 SD.
- Post: 15 samples (14 patients), 5 benefit / 10 no benefit, prefixes 3 CR / 6 NR / 6 SD.

## Known caveats

- **Unpaired design**: pre and post samples come from different patients. `post_vs_pre` is a between-patient comparison and is confounded with patient mix: no CR-prefix patient is in the pre group, and the post group has more benefit samples (5/15 vs 2/7).
- **Duplicate patient**:
  - SD6336.1 (GSM5029355) and SD6336.2 (GSM5029356) are both post-treatment, with separate BioSamples, and have the same clinical record. They are probably two lesions or biopsies from one patient.
  - Hammerlab's 24-sample RNA set has only one 6336 library (`SK_MEL_598_2T`). The `_2` suffix suggests it corresponds to GEO ".2", but the suffixes do not line up consistently (e.g. CR9699.1 ↔ `SK_MEL_545T`).
  - If you keep one sample per patient, note that the prior audit's choice (drop GSM5029356, the shallower library) may drop the library the earlier papers used.
- **Missing vs earlier publications**: Nathanson/Hammerlab RNA-seq had 24 samples (9 pre / 15 post). GEO has 22 (7 pre / 15 post):
  - Missing from GEO: **CR6126** (pre, benefit), **LSD0167** (pre, benefit), **SD5118** (post, no benefit).
  - Added in GEO: the second SD6336 lesion.
  - So GEO pre-treatment samples lose both missing benefit cases. Pre-treatment benefit in GEO is only 2/7.
- **Prefix ≠ benefit**: CR7623 has Benefit = FALSE, and the SD patients are split 3 TRUE / 4 FALSE (see Response definition). Benefit labels come from an external file (Hammerlab), not from GEO.
- **`biosite`**:
  - The empty string in SRA is GEO "unknown" and is not missing data. All three unknown samples are post-treatment, so in `~group + biosite` they carry no information for the group contrast (prior audit, verifier-confirmed).
  - The field is the primary melanoma type, not the biopsy site.
  - Biopsy anatomical site (lymph node vs subcutaneous, etc.) is not available. Nathanson notes that lymph-node resections had much higher CIBERSORT immune scores.
- **Possible sequencing batch**: the 4 post-treatment NR samples with 1-2 runs (GSM5029347, GSM5029350, GSM5029351, GSM5029352) have about 7-8.5 Gb vs 4.7-6.0 Gb for the rest. Check them on MDS/RLE plots.
- **Discordant lesion**: Nathanson says one post-treatment RNA-seq lesion was discordant (lesion progression did not match patient benefit) but does not identify it.
- **Treatment heterogeneity**: doses range from 3 mg/kg ×2 to 10 mg/kg ×34. Some patients had prior systemic therapy (0-3 lines). There is one ipilimumab + dacarbazine patient and one ipilimumab + vemurafenib patient.
- **Processed data mismatch**: GEO processing describes featureCounts counts, but the deposited file is a TPM xlsx.
- **Cohort overlap within the meta-analysis**:
  - The same patients and RNA underlie Chiappinelli 2015 (viral-mimicry/ERV signature, Fig. 7c,d), Nathanson 2017 and Zappasodi 2021. Do not count these as independent cohorts.
  - No overlap with Van Allen 2015 (*Science*, PMID 26359337) was found. That cohort was accrued through DeCOG (Germany), sequenced from FFPE at the Broad, deposited as dbGaP phs000452, and treated by Nathanson as a separate "DFCI" dataset.
- **Unrelated file**: `doc/GSE183924_Clinical_Data_with_CIBERSORT_analysis_for_GEO.xlsx` belongs to PRJNA762343 (oesophageal cancer), not to this project (prior audit).

## Key findings of the original study

Zappasodi 2021, human data (Results; Fig. 1a; Extended Data Fig. 1e,f):
- At baseline, expression of glucose-catabolism genes was often negatively correlated with immune-cell infiltration scores.
- After ipilimumab these negative correlations were weaker, and some glycolysis genes became positively correlated with immune subsets. LDHA and the lactate transporter SLC16A1 (MCT1) stayed inversely correlated with immune infiltrates.

Zappasodi 2021, mouse data (Abstract; Figs 2-4):
- Anti-CTLA-4 worked better against glycolysis-defective tumours (LDHA-knockdown 4T1 and B16). This came with destabilisation of intratumoural Tregs into IFNγ/TNF-producing cells. The effect depended on Treg glycolysis and CD28 signalling.

Same RNA-seq in earlier papers:
- Nathanson 2017: in pre-treatment samples, benefit was associated with mutation and neoantigen burden; in post-treatment samples it was not. Benefiting tumours were enriched for IFNγ/IFNα gene sets.
- Chiappinelli 2015: a high "viral defense" (ERV/dsRNA-induced interferon) signature was associated with durable clinical benefit. This is directly relevant to TE analyses.
