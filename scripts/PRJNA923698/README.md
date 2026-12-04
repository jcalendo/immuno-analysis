# PRJNA923698: Campbell 2023, CheckMate 064 melanoma tumour RNA-seq (sequential nivolumab / ipilimumab)

- **SRA / BioProject**: PRJNA923698. The BioProject has 248 runs: 160 WXS and 88 RNA-Seq (one run per BioSample). **Only the 55 CheckMate 064 RNA-Seq runs are used** (`samples.csv`); the 33 CheckMate 067 RNA runs (exome-capture libraries) and all WXS runs are excluded. There is no GEO series; `samples.csv` `sample` = BioSample accession. [ENA filereport `doc/PRJNA923698_filereport.tsv`; BioSample attributes `doc/PRJNA923698_biosample.csv`]
- **Publication**: Campbell KM, Amouzgar M, Pfeiffer SM, Howes TR, Medina E, Travers M, Steiner G, Weber JS, Wolchok JD, Larkin J, Hodi FS, Boffo S, Salvador L, Tenney D, Tang T, Thompson MA, Spencer CN, Wells DK, Ribas A. *Prior anti-CTLA-4 therapy impacts molecular characteristics associated with anti-PD-1 response in advanced melanoma.* Cancer Cell 2023;41(4):791-806.e4. PMID 37037616; DOI [10.1016/j.ccell.2023.03.010](https://doi.org/10.1016/j.ccell.2023.03.010); PMCID PMC10187051. Processed data and harmonized clinical annotation: https://github.com/ParkerICI/MORRISON-1-public. [PubMed; paper "Data and Code Availability"]
- **Disease**: unresectable stage III/IV melanoma. Subtypes among the 42 CheckMate 064 patients: cutaneous 34, uveal 4, mucosal 3, acral 1. [BioSample; Weber et al. 2016]
- **Treatment / agent**: nivolumab 3 mg/kg every 2 weeks for 6 doses, then a planned switch to ipilimumab 3 mg/kg every 3 weeks for 4 doses (`PD1-to-CTLA4`), or the reverse sequence (`CTLA4-to-PD1`). Both arms then received nivolumab 3 mg/kg every 2 weeks until progression or toxicity. [Weber et al. Lancet Oncol 2016, PMID 27269740, abstract]
- **Trial**: CheckMate 064 (CA209-064, NCT01783938): randomised, open-label phase 2 at nine US academic centres. [paper Key resources table; Weber 2016]
- **Institution(s)**: analysis led by UCLA (Ribas lab; lead contact K. M. Campbell) and the Parker Institute for Cancer Immunotherapy, with Bristol Myers Squibb (sponsor; BioSample `biomaterial_provider`). [PubMed affiliations]

## Study design

- **Paper scope**: Campbell et al. harmonized WES and RNA-seq from seven melanoma ICI cohorts (CheckMate 038, 064, 067, Gide et al., Hugo et al., Liu et al., Van Allen et al.; 514 patients). CheckMate 064 and 067 were new and are the only cohorts deposited in PRJNA923698. [paper Results "Cohort summary"]
  - CheckMate 038 = PRJNA356761 in this project, but none of its samples are in PRJNA923698, so there is **no sample overlap** with other cohorts here. (Gide et al., PRJEB23709, was excluded from this project because it is a capture library, TruSeq RNA Access.)
- **Patients used here**: 42 CheckMate 064 patients, 55 libraries (42 pre, 10 on, 3 post). Paper Table 1 lists 42 CheckMate 064 patients with WES and/or RNA-seq. [BioSample; paper Table 1]
- **Biopsy timing**: the trial required lesions suitable for biopsy at baseline and at week 13 (the end of the first induction agent, before the switch). BioSample `timepoint` encodes `<arm>-pre`, `-on` and `-post`. We take `pre` = baseline before the first drug and `on` = the week-13 biopsy. The timing of `post` is not described in the paper or the BioSample record. [Weber 2016 Methods; BioSample]
- **All patients are ICI-naive**: BioSample `prior` = naive for every sample; the authors' table gives `previous.treatment` = ipi-naive. Weber 2016 allowed at most one previous systemic therapy, but no prior anti-CTLA-4/anti-PD-1 is recorded. [BioSample; MORRISON-1-public]
- **RNA-seq analyses in the paper**: edgeR glmQLF on baseline cutaneous anti-PD-1-treated samples, CR/PR vs PD, with `cohort` as a covariate for library-prep batch (FDR <= 0.1). The CheckMate 064 sequential arms were not part of those anti-PD-1 analyses; they were used in the TIARA-PD-1 validation across "other ICI regimens" (Figure S5). [paper STAR Methods "RNAseq analysis"; Results]

## Response definition

- **Criteria**: RECIST 1.1 best overall response (`bor`). Samples needed an evaluable RECIST response to be included. [paper "Experimental model and subject details"]
- **Paper grouping**: responders = CR + PR vs PD; **SD was excluded** from categorical comparisons. [paper STAR Methods]
- **Sequential arms**: CheckMate 064 reported BOR "during the overall study", i.e. over both induction agents plus nivolumab maintenance, and BOR "disregarded the week 13 tumour assessment". So `bor` is the response to the whole sequence, not to the first agent. Campbell et al. do not restate this definition; we assume they used the trial BOR (unverified). [Weber 2016 Methods and Table 5]
- **Values in this set**: PD, PR and SD only; **there is no CR** among the 42 patients. In 01/02 the responder group is still called `CRPR` (it contains only PR) so that contrast names match the other cohorts.
- **This project**: CRPR / SD / PD with SD as its own group (as in PRJNA356761); clinical benefit (PR + SD) vs PD as a secondary grouping.
- `bor` is constant within patient, so on/post samples carry the patient's BOR.

## Samples and sequencing

| Level | Libraries | Patients | pre / on / post | BOR (PR / SD / PD) |
|---|---|---|---|---|
| BioProject RNA-Seq (064 + 067) | 88 | 75 | 75 / 10 / 3 | 23 / 16 / 44 (+ 5 CR, all 067) |
| `samples.csv` (CheckMate 064 only) | 55 | 42 | 42 / 10 / 3 | 14 / 10 / 31 |
| Primary set (pre only) | 42 | 42 | 42 / 0 / 0 | 14 / 6 / 22 |
| Cutaneous sensitivity set | 34 | 34 | 34 / 0 / 0 | 13 / 5 / 16 |

Pre-treatment by arm: CTLA4-to-PD1 = PD 13 / SD 5 / PR 5 (n = 23); PD1-to-CTLA4 = PD 9 / SD 1 / PR 9 (n = 19).

- **Excluded: CheckMate 067 RNA-seq (33 libraries, 33 patients).** Those libraries were made with the **Illumina TruSeq RNA Exome** kit, which is exome capture (ENA `library_selection` = "Hybrid Selection"). Capture keeps exonic sequence and removes most intronic and intergenic reads, where most TE loci sit, so TE quantification is not comparable with whole-transcriptome libraries. The project keeps only whole-transcriptome RNA-seq. [paper STAR Methods "RNAseq analysis" and Key resources table; ENA]
- **Library prep (retained samples)**: CheckMate 064 = **Illumina Stranded mRNA** (poly-A, stranded, whole transcriptome). ENA `library_selection` = "unspecified" for all 55. [paper STAR Methods; Key resources table; ENA]
- **Strandedness**: the kit is dUTP stranded (reverse); to be confirmed by Salmon `lib_type A` after quantification.
- **Read layout and length**: paired-end, **2 x 51 bp** (base_count / read_count / 2 = 50.9-51.0 for every run). [ENA]
- **Platform**: Illumina HiSeq 2500 for all runs. [ENA]
- **Depth**: 49.4-67.3 M read pairs per run (median 54.8 M). [ENA]
- **Tissue**: tumour biopsies (BioSample `tissue` = tumor). Fresh-frozen vs FFPE is not reported. Anatomic site is NA for all CheckMate samples in the authors' table.
- **Batches**: one trial and one library kit. No batch or sequencing-run variable is deposited.

## Metadata available

`doc/PRJNA923698_biosample.csv` (BioSample attributes for all 88 RNA runs, collected by `scripts/fetchMetadata.py`; the 01/02 scripts filter it to `cohort == "CheckMate 064"`). Columns after `janitor::clean_names()`, with counts for the 55 CheckMate 064 libraries:

| Column | Levels (n of 55) | Notes |
|---|---|---|
| `run` / `biosample` | SRR / SAMN, unique | `biosample` is the join key with `colnames(se)` |
| `sample_alias` | e.g. `355237_rna_064`, `AE255288-5_rna_064` | matches the authors' `sample.id` |
| `isolate` | 42 patients, e.g. `CA209064-4-64018_064` | patient ID (`subject.id` in the authors' table) |
| `cohort` | CheckMate 064 55 | (CheckMate 067 rows in the file are excluded) |
| `treatment` | CTLA4-to-PD1 32, PD1-to-CTLA4 23 | arm |
| `timepoint` | CTLA4-to-PD1-pre 23, PD1-to-CTLA4-pre 19, CTLA4-to-PD1-on 7, PD1-to-CTLA4-on 3, CTLA4-to-PD1-post 2, PD1-to-CTLA4-post 1 | arm + visit |
| `bor` | PD 31, PR 14, SD 10 | RECIST BOR, constant within patient; no CR |
| `subtype` | cutaneous 43, uveal 8, mucosal 3, acral 1 | |
| `sex` | male 43, female 12 (patients: 33 / 9) | |
| `age` | 30-84 (pre samples median 62.5) | |
| `prior` | naive 55 | constant |
| constant | `disease` melanoma, `tissue` tumor, `sample_type` rna, `biomaterial_provider` Bristol Myers Squibb | |

All BioSample fields were checked against the authors' `RNA-CancerCell-MORRISON1-metadata.tsv`: patient, timepoint, BOR and subtype agree for every sample. PFS and OS (months, without event status) are available per patient in the authors' `Subjects-CancerCell-MORRISON1-metadata.tsv` but are not used.

## Sample table

All 55 CheckMate 064 RNA libraries, ordered by patient and visit. M pairs = ENA `read_count` / 1e6. BOR from BioSample `bor`.

| BioSample | SRR | alias | patient (`isolate`) | timepoint | treatment | BOR | subtype | sex | M pairs | notes |
|---|---|---|---|---|---|---|---|---|---|---|
| SAMN32732324 | SRR23079219 | 355237_rna_064 | CA209064-4-64018_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | SD | cutaneous | male | 59.3 |  |
| SAMN32732323 | SRR23079220 | 355228_rna_064 | CA209064-4-64018_064 | CTLA4-to-PD1-on | CTLA4-to-PD1 | SD | cutaneous | male | 55.2 | on/post: descriptive only |
| SAMN32732325 | SRR23079218 | 355158_rna_064 | CA209064-4-64020_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PR | cutaneous | male | 62.6 |  |
| SAMN32732328 | SRR23079214 | 355159_rna_064 | CA209064-4-64026_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PR | cutaneous | male | 56.8 |  |
| SAMN32732329 | SRR23079213 | AE255288-5_rna_064 | CA209064-4-64028_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PD | cutaneous | female | 53.4 |  |
| SAMN32732333 | SRR23079209 | 355236_rna_064 | CA209064-4-64030_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PD | cutaneous | male | 58.6 |  |
| SAMN32732332 | SRR23079210 | 355234_rna_064 | CA209064-4-64030_064 | CTLA4-to-PD1-on | CTLA4-to-PD1 | PD | cutaneous | male | 58.0 | on/post: descriptive only |
| SAMN32732337 | SRR23079260 | 355264_rna_064 | CA209064-4-64033_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PD | cutaneous | male | 53.0 |  |
| SAMN32732336 | SRR23079205 | 355220_rna_064 | CA209064-4-64033_064 | CTLA4-to-PD1-on | CTLA4-to-PD1 | PD | cutaneous | male | 52.4 | on/post: descriptive only |
| SAMN32732340 | SRR23079257 | AE456921-5_rna_064 | CA209064-4-64034_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PR | cutaneous | male | 60.0 |  |
| SAMN32732343 | SRR23079254 | 355173_rna_064 | CA209064-4-64039_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PR | cutaneous | female | 56.3 |  |
| SAMN32732346 | SRR23079250 | 355203_rna_064 | CA209064-4-64044_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PR | cutaneous | male | 53.9 |  |
| SAMN32732349 | SRR23079247 | 355260_rna_064 | CA209064-4-64045_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PR | cutaneous | male | 55.6 |  |
| SAMN32732351 | SRR23079245 | 355251_rna_064 | CA209064-4-64049_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PD | cutaneous | male | 54.8 |  |
| SAMN32732350 | SRR23079246 | 355250_rna_064 | CA209064-4-64049_064 | CTLA4-to-PD1-on | CTLA4-to-PD1 | PD | cutaneous | male | 53.4 | on/post: descriptive only |
| SAMN32732354 | SRR23079242 | 355238_rna_064 | CA209064-4-64055_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PR | cutaneous | female | 55.3 |  |
| SAMN32732355 | SRR23079241 | 355262_rna_064 | CA209064-4-64066_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PR | mucosal | male | 54.1 | excluded from cutaneous sensitivity (mucosal) |
| SAMN32732359 | SRR23079236 | 355245_rna_064 | CA209064-4-64067_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PD | uveal | female | 54.7 | excluded from cutaneous sensitivity (uveal) |
| SAMN32732358 | SRR23079237 | 355226_rna_064 | CA209064-4-64067_064 | PD1-to-CTLA4-on | PD1-to-CTLA4 | PD | uveal | female | 57.0 | on/post: descriptive only |
| SAMN32732360 | SRR23079235 | 355233_rna_064 | CA209064-4-64069_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | SD | cutaneous | male | 51.7 |  |
| SAMN32732363 | SRR23079204 | 355195_rna_064 | CA209064-4-64077_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PD | cutaneous | male | 52.4 |  |
| SAMN32732364 | SRR23079203 | 355181_rna_064 | CA209064-4-64080_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PR | cutaneous | male | 52.2 |  |
| SAMN32732367 | SRR23079199 | 355161_rna_064 | CA209064-4-64083_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PD | cutaneous | male | 67.3 |  |
| SAMN32732370 | SRR23079196 | 355169_rna_064 | CA209064-4-64102_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PD | cutaneous | male | 51.5 |  |
| SAMN32732371 | SRR23079195 | 355166_rna_064 | CA209064-4-64105_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | SD | cutaneous | male | 54.6 |  |
| SAMN32732372 | SRR23079194 | 355204_rna_064 | CA209064-4-64108_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PR | cutaneous | male | 51.9 |  |
| SAMN32732375 | SRR23079191 | 355253_rna_064 | CA209064-4-64112_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PR | cutaneous | female | 55.5 |  |
| SAMN32732378 | SRR23079187 | 355240_rna_064 | CA209064-4-64114_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PD | cutaneous | male | 57.3 |  |
| SAMN32732379 | SRR23079186 | 355164_rna_064 | CA209064-4-64125_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | SD | cutaneous | male | 58.4 |  |
| SAMN32732380 | SRR23079185 | 355167_rna_064 | CA209064-4-64127_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PD | cutaneous | female | 56.1 |  |
| SAMN32732383 | SRR23079182 | AF435025-1_rna_064 | CA209064-4-64140_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PD | cutaneous | male | 53.2 |  |
| SAMN32732384 | SRR23079181 | 355252_rna_064 | CA209064-4-64142_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PD | acral | male | 53.3 | excluded from cutaneous sensitivity (acral) |
| SAMN32732387 | SRR23079128 | AF435020-1_rna_064 | CA209064-4-64146_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PD | cutaneous | male | 58.9 |  |
| SAMN32732390 | SRR23079124 | AF686805-1_rna_064 | CA209064-4-64149_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PD | uveal | female | 49.6 | excluded from cutaneous sensitivity (uveal) |
| SAMN32732391 | SRR23079123 | AG188915-1_rna_064 | CA209064-4-64149_064 | CTLA4-to-PD1-on | CTLA4-to-PD1 | PD | uveal | female | 51.8 | on/post: descriptive only |
| SAMN32732392 | SRR23079122 | AF709533-1_rna_064 | CA209064-4-64155_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PR | cutaneous | male | 51.4 |  |
| SAMN32732395 | SRR23079119 | AF709536-1_rna_064 | CA209064-4-64156_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PD | mucosal | male | 55.4 | excluded from cutaneous sensitivity (mucosal) |
| SAMN32732398 | SRR23079115 | AG193969-1_rna_064 | CA209064-4-64157_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PD | cutaneous | male | 59.4 |  |
| SAMN32732401 | SRR23079112 | AF709537-1_rna_064 | CA209064-4-64158_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PD | cutaneous | male | 54.9 |  |
| SAMN32732402 | SRR23079111 | AG193962-1_rna_064 | CA209064-4-64158_064 | PD1-to-CTLA4-post | PD1-to-CTLA4 | PD | cutaneous | male | 49.4 | on/post: descriptive only |
| SAMN32732403 | SRR23079110 | AF709539-1_rna_064 | CA209064-4-64159_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PD | cutaneous | female | 56.2 |  |
| SAMN32732406 | SRR23079106 | AF709538-1_rna_064 | CA209064-4-64160_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PR | cutaneous | male | 52.3 |  |
| SAMN32732409 | SRR23079103 | AF709529-1_rna_064 | CA209064-4-64170_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PR | cutaneous | male | 55.4 |  |
| SAMN32732412 | SRR23079100 | AF709527-1_rna_064 | CA209064-4-64174_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PD | uveal | male | 51.8 | excluded from cutaneous sensitivity (uveal) |
| SAMN32732415 | SRR23079174 | AF709540-1_rna_064 | CA209064-4-64176_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PD | mucosal | male | 53.8 | excluded from cutaneous sensitivity (mucosal) |
| SAMN32732418 | SRR23079170 | 355255_rna_064 | CA209064-7-64050_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | SD | cutaneous | male | 52.2 |  |
| SAMN32732419 | SRR23079169 | 355257_rna_064 | CA209064-7-64050_064 | PD1-to-CTLA4-on | PD1-to-CTLA4 | SD | cutaneous | male | 54.9 | on/post: descriptive only |
| SAMN32732422 | SRR23079166 | 355213_rna_064 | CA209064-7-64090_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | SD | uveal | male | 58.0 | excluded from cutaneous sensitivity (uveal) |
| SAMN32732423 | SRR23079165 | 355272_rna_064 | CA209064-7-64090_064 | CTLA4-to-PD1-on | CTLA4-to-PD1 | SD | uveal | male | 58.0 | on/post: descriptive only |
| SAMN32732424 | SRR23079164 | AG223712-5_rna_064 | CA209064-7-64090_064 | CTLA4-to-PD1-post | CTLA4-to-PD1 | SD | uveal | male | 54.8 | on/post: descriptive only |
| SAMN32732427 | SRR23079160 | 355175_rna_064 | CA209064-7-64092_064 | CTLA4-to-PD1-pre | CTLA4-to-PD1 | PD | cutaneous | male | 60.5 |  |
| SAMN32732428 | SRR23079159 | 355205_rna_064 | CA209064-7-64092_064 | CTLA4-to-PD1-on | CTLA4-to-PD1 | PD | cutaneous | male | 52.7 | on/post: descriptive only |
| SAMN32732429 | SRR23079158 | 355211_rna_064 | CA209064-7-64092_064 | CTLA4-to-PD1-post | CTLA4-to-PD1 | PD | cutaneous | male | 54.7 | on/post: descriptive only |
| SAMN32732432 | SRR23079155 | 355168_rna_064 | CA209064-7-64107_064 | PD1-to-CTLA4-pre | PD1-to-CTLA4 | PD | cutaneous | female | 55.3 |  |
| SAMN32732433 | SRR23079154 | 355171_rna_064 | CA209064-7-64107_064 | PD1-to-CTLA4-on | PD1-to-CTLA4 | PD | cutaneous | female | 54.4 | on/post: descriptive only |

## Known caveats

- **CheckMate 067 is excluded** (33 exome-capture libraries; see Samples and sequencing). This removes all CR patients and the CTLA4, PD1 and Combo arms, and leaves 42 patients.
- **No complete responders**: the responder group (`CRPR`) is 14 PR patients. The comparison is PR vs PD (22) and PR vs SD (6); the SD group is small.
- **Sequential regimens**: BOR reflects both drugs plus nivolumab maintenance. Arm is a covariate. Response differs by arm (PR 5/23 for CTLA4-to-PD1 vs 9/19 for PD1-to-CTLA4), consistent with the trial.
- **No direct counterpart in the paper**: the paper's anti-PD-1 DE analyses did not use the CheckMate 064 sequential arms.
- **Melanoma subtype**: 8 of 42 pre-treatment samples are non-cutaneous (uveal 4, mucosal 3, acral 1); all except one mucosal PR are PD or SD. A cutaneous-only sensitivity fit is run (n = 34: PR 13 / SD 5 / PD 16).
- **On/post biopsies (13 libraries, 11 patients) are all from PD or SD patients**, so on-treatment response contrasts are impossible. "On" mixes 7 biopsies on ipilimumab (CTLA4-to-PD1) and 3 on nivolumab (PD1-to-CTLA4); 3 of the 11 patients are uveal. They are analysed only as a descriptive within-patient change.
- **`post` timing is undocumented.** It may be week 25 (end of induction) or later; not stated in the paper or BioSample.
- **SD handling differs from the paper** (the paper excluded SD; we keep it as a separate group and add a benefit grouping).
- **Sex imbalance**: 33 of 42 patients are male; all 6 SD patients are male. Not modelled.
- **Survival data have no event status** (authors' README), so PFS/OS are not used.

## Key findings of the original study

- Across 514 patients from seven cohorts, TMB was associated with anti-PD-1 response in cutaneous melanoma only in **anti-CTLA-4-experienced** tumours (p = 0.0062), not in anti-CTLA-4-naive tumours. [Results, Figure 2B]
- **PIK3C2G missense mutations** were enriched in anti-PD-1 responders (FDR = 0.15 in cutaneous; FDR = 0.033 across subtypes); the addition of CheckMate 038/064/067 supported this. [Figure 2C-E]
- In baseline cutaneous anti-PD-1-treated tumours (n = 131), prior anti-CTLA-4 changed which genes and pathways separated CR/PR from PD. Anti-CTLA-4-experienced responders had the strongest inflammatory, immunoglobulin, CD8 T-cell, B-cell, TLS and cDC1 signatures. [Figures 3-5]
- The **TIARA-PD-1** aggregate immune score was higher in responders. In other ICI regimens (including the CheckMate 064 sequences) CR/PR tended to have higher TIARA-PD-1, and on-treatment samples scored higher than baseline in the anti-PD-1 and CTLA4-to-PD1 regimens. [Figures 5, S5]
- Response-prediction models improved when interactions with prior anti-CTLA-4 were included (LOOCV accuracy 74.8% vs 65.6% / 62.6%). [Figure 6]
- In the per-cohort sensitivity analysis, the combined CheckMate 064-067 cohort correlated only weakly with the aggregate DE ranks (Pearson 0.085). [Figure S3D]
