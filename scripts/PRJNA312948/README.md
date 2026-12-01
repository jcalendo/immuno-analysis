# PRJNA312948: Pre-treatment metastatic melanoma RNA-seq, anti-PD-1 (Hugo 2016)

- **GEO / SRA / BioProject**: GSE78220 / SRP070710 / PRJNA312948. GEO platform GPL11154 (Illumina HiSeq 2000). Public since 2016-03-18. The GEO supplementary file is `GSE78220_PatientFPKM.xlsx` (cuffnorm FPKM). [GEO]
- **Publication**: Hugo W, Zaretsky JM, Sun L, Song C, Moreno BH, Hu-Lieskovan S, Berent-Maoz B, Pang J, Chmielowski B, Cherry G, Seja E, Lomeli S, Kong X, Kelley MC, Sosman JA, Johnson DB, Ribas A, Lo RS. *Genomic and Transcriptomic Features of Response to Anti-PD-1 Therapy in Metastatic Melanoma.* Cell 2016;165(1):35-44. PMID 26997480; DOI [10.1016/j.cell.2016.02.065](https://doi.org/10.1016/j.cell.2016.02.065); PMCID PMC4808437. [PubMed]
- **Disease**: Metastatic melanoma. AJCC M stage in GEO `disease status`: M1c 22, M1b 3, M1a 2, M0 1. [GEO]
- **Treatment / agent**: Anti-PD-1. The paper says "All patients received either pembrolizumab or nivolumab" (Experimental Procedures, Tumor Specimens). The GEO `treatment` field says `Pembrolizumab` for all 28 samples. Per-patient drug is reportedly in paper Table S1A, which I did not check. [paper; GEO]
- **Trial**: No NCT number is reported in the paper's main text or in GEO.
- **Institution(s)**: UCLA (Lo and Ribas labs; GEO contact) and Vanderbilt-Ingram Cancer Center (Kelley, Sosman, Johnson). GEO `study site` has two values, `UCLA` and `VIC`. I read `VIC` as Vanderbilt-Ingram from the author affiliations; GEO does not spell it out. [PubMed affiliations; GEO]

## Study design

- **Cohort.** Retrospective tissue cohort of patients with metastatic melanoma treated with anti-PD-1. Thirty-eight tumors had whole-exome sequencing (WES): 32 pre-treatment tumors, 2 cultures derived from pre-treatment tumors, 3 early on-treatment tumors without response and 1 early on-treatment tumor with response. **28 of these with sufficient RNA quality** were RNA-seq'd, from 27 patients: Pt27 has two pre-treatment biopsies from different sites. [paper, Experimental Procedures]
- **Treatment schedule.** Dose and schedule are not reported in the main text.
- **Biopsy timing.** 27 of 28 RNA-seq tumors are pre-treatment and 1 of 28 is "early on-treatment" (Results, "Co-enriched Transcriptomic Signatures"). In GEO, `biopsy time` is `on-treatment` only for Pt16 (GSM2069836). How many days before or after the first dose each biopsy was taken is not reported. [paper; GEO]
- **Prior therapy.** Some patients had previous MAPK inhibitor (MAPKi) therapy (GEO `previous mapki`: 12 of 28 samples are Y). In the WES set, 14 of 38 patients had prior MAPKi. [GEO; paper, Results]
- **Endpoints.** The primary endpoint was objective tumor response (responder vs non-responder) by irRECIST. Overall survival was a secondary endpoint (Fig. 1A,B,D; Fig. 2E). GEO gives `overall survival (days)` and `vital status` per sample. [paper; GEO]

## Response definition

- **Paper definition.** "Responding pretreatment tumors were derived from patients who went on to have complete or partial responses or stable disease control (with mixed responses excluded)... Non-responding tumors were derived from patients who had progressive disease. These response patterns were based on irRECIST." So responders are CR + PR + SD and non-responders are PD. The assessment timepoint is not reported in the main text. [paper, Results first section]
- **RNA-seq groups.** 15 responding and 13 non-responding samples. **There is no SD sample in the RNA-seq set**, so the "SD = responder" rule never comes into play. The 15 responders are 5 CR + 10 PR and count both Pt27 biopsies. The 13 non-responders are all PD and include the on-treatment Pt16. [paper; GEO]
- **GEO / run-table fields.** `anti-pd-1 response` (after `clean_names`: `anti_pd_1_response`) takes the values `Complete Response` 5, `Partial Response` 10 and `Progressive Disease` 13. `source_name` repeats the same information (`tumor biopsy_<response>`). Both 01 and 02 recode these to CR/PR/PD. 02 also builds a two-level responder variable (CR+PR vs PD) that matches the paper's grouping. [run table; 02_analysis.qmd]

## Samples and sequencing

| Source | n | Notes |
|---|---|---|
| GEO GSE78220 | 28 GSM (GSM2069823-GSM2069850) | 27 patients |
| SRA run table (`doc/PRJNA312948_SraRunTable.csv`) | 28 runs (SRR3184279-SRR3184306) | 1 run per GSM, all PAIRED |
| `samples.csv` | 28 rows | 1:1 GSM to SRR. read1 and read2 are present for every row |
| `data/PRJNA312948/03_rmskProfiler/se.rds` | 28 columns (GSM ids) | ~1.71M features (prior audit) |
| 01_analysis.qmd after filtering | 26 | Drops Pt16 (on-treatment) and GSM2069843 (second Pt27 biopsy): PD 12, PR 10, CR 4 (same as 02) |
| 02_analysis.qmd after filtering | 26 | Drops Pt16 (on-treatment) and GSM2069843 (second Pt27 biopsy): PD 12, PR 10, CR 4 |

- **Tissue.** GEO `tissue` says "Melanoma biopsies". RNA was extracted with the mirVana kit. Whether the tissue was fresh-frozen or FFPE is **not reported** in GEO or in the paper's main text. [GEO]
- **Library prep.** Poly(A) enrichment. Two kits were used: **TruSeq RNA Sample Prep Kit v2 (unstranded)** and **KAPA stranded RNA kit (stranded)** (GEO extract protocol). Per sample, GEO `stranded/unstranded rnaseq` gives 21 unstranded and 7 stranded. The paper does not mention that two protocols were used. [GEO]
- **Read layout and platform.** Paired-end 2x100 on an Illumina HiSeq 2000 [paper; GEO]. In SRA, AvgSpotLen is 200 for 22 runs and 197 for 6 runs (Pt16 and the 5 VIC samples). [run table]
- **Depth.** 7.31e9 bases (Pt8, about 36.6M read pairs) to 21.49e9 bases (Pt6, about 107M pairs). No run has low depth. [run table]
- **Batches.** Strandedness is the main technical batch, and it is nested with site. All 5 VIC samples are stranded. The only stranded UCLA samples are the two Pt27 biopsies. MDS in 01 shows a clear stranded/unstranded effect. [run table; 01_analysis.qmd]
- **Original processing.** TopHat2 alignment to hg19, then cuffquant/cuffnorm FPKM with `--frag-bias-correct --multi-read-correct`. For GSVA, htseq-count was followed by edgeR logCPM. [paper; GEO]

## Metadata available

Run-table columns after `janitor::clean_names()`. Constant columns are omitted: assay type, instrument, layout, organism, `tissue` = "Melanoma biopsies" and `treatment` = "Pembrolizumab". Counts are over all 28 samples.

| Column | Levels (count) |
|---|---|
| `geo_accession_exp` | GSM id. This is the key that matches `colnames(se)` |
| `patient_id` | 27 levels, Pt1-Pt38 (not consecutive). Pt27 appears twice |
| `anti_pd_1_response` | Progressive Disease 13; Partial Response 10; Complete Response 5 |
| `biopsy_time` | pre-treatment 27; on-treatment 1 (Pt16) |
| `stranded_unstranded_rnaseq` | unstranded 21; stranded 7 |
| `study_site` | UCLA 23; VIC 5 |
| `previous_mapki` | N 16; Y 12 |
| `gender` | male 20; female 8 |
| `disease_status` (M stage) | M1c 22; M1b 3; M1a 2; M0 1 |
| `vital_status` | Alive 16; Dead 12 |
| `anatomical_location` | 25 free-text biopsy sites (e.g. "Lung", "L forearm, SC") |
| `braf` | blank 14; V600E 9; V600K 2; V600R 1; L331F 1; "K483T, D594N" 1 |
| `nras` | blank 22; T50I 2 (Pt27 x2); Q61L, Q61K, Q61R, G13D 1 each |
| `nf1` | blank 22; 6 distinct mutation strings |

**Only in GEO** (not in the SRA run table): `age (yrs)`, from 19 to 84, and `overall survival (days)`, which is `NA` for Pt8. Get them from the GEO SOFT text if you need them. [GEO]

## Sample table

Sources: GEO characteristics and the SRA run table. "Strand" is GEO `stranded/unstranded rnaseq`; "MAPKi" is `previous mapki`; "OS" is overall survival in days. The "In 02" column gives the status in `02_analysis.qmd`.

| GSM | SRR | Patient | Timepoint | Response | Site | Strand | MAPKi | Sex | Age | M stage | OS (d) / status | BRAF | In 02 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| GSM2069823 | SRR3184279 | Pt1 | pre | PD | UCLA | unstranded | N | F | 66 | M1b | 607 / Dead | - | yes |
| GSM2069824 | SRR3184280 | Pt2 | pre | PR | UCLA | unstranded | N | M | 55 | M1c | 927 / Alive | - | yes |
| GSM2069825 | SRR3184281 | Pt4 | pre | PR | UCLA | unstranded | Y | M | 62 | M1c | 948 / Alive | L331F | yes |
| GSM2069826 | SRR3184282 | Pt5 | pre | PR | UCLA | unstranded | N | M | 61 | M1c | 439 / Alive | V600E | yes |
| GSM2069827 | SRR3184283 | Pt6 | pre | PR | UCLA | unstranded | Y | M | 51 | M1c | 882 / Alive | V600E | yes |
| GSM2069828 | SRR3184284 | Pt7 | pre | PD | UCLA | unstranded | N | F | 55 | M1c | 662 / Dead | - | yes |
| GSM2069829 | SRR3184285 | Pt8 | pre | CR | UCLA | unstranded | N | M | 69 | M1a | NA / Alive | V600R | yes |
| GSM2069830 | SRR3184286 | Pt9 | pre | CR | UCLA | unstranded | N | M | 68 | M0 | 1054 / Alive | V600K | yes |
| GSM2069831 | SRR3184287 | Pt10 | pre | PD | UCLA | unstranded | Y | M | 60 | M1a | 387 / Alive | - | yes |
| GSM2069832 | SRR3184288 | Pt12 | pre | PD | UCLA | unstranded | N | M | 59 | M1c | 327 / Dead | V600E | yes |
| GSM2069833 | SRR3184289 | Pt13 | pre | CR | UCLA | unstranded | N | F | 53 | M1c | 917 / Alive | - | yes |
| GSM2069834 | SRR3184290 | Pt14 | pre | PD | UCLA | unstranded | N | F | 27 | M1c | 54 / Alive | V600E | yes |
| GSM2069835 | SRR3184291 | Pt15 | pre | PR | UCLA | unstranded | Y | M | 70 | M1b | 980 / Dead | - | yes |
| GSM2069836 | SRR3184292 | Pt16 | **on** | PD | UCLA | unstranded | Y | M | 19 | M1b | 186 / Dead | V600E | **no** (on-treatment) |
| GSM2069837 | SRR3184293 | Pt19 | pre | PR | UCLA | unstranded | N | M | 45 | M1c | 1060 / Alive | - | yes |
| GSM2069838 | SRR3184294 | Pt20 | pre | PD | UCLA | unstranded | N | F | 63 | M1c | 337 / Dead | - | yes |
| GSM2069839 | SRR3184295 | Pt22 | pre | PD | UCLA | unstranded | N | M | 55 | M1c | 182 / Dead | V600E | yes |
| GSM2069840 | SRR3184296 | Pt23 | pre | PD | UCLA | unstranded | Y | M | 63 | M1c | 103 / Dead | V600K | yes |
| GSM2069841 | SRR3184297 | Pt25 | pre | PD | UCLA | unstranded | Y | M | 74 | M1c | 262 / Dead | - | yes |
| GSM2069842 | SRR3184298 | Pt27 (Pt27A) | pre | CR | UCLA | stranded | N | M | 83 | M1c | 548 / Alive | - | yes |
| GSM2069843 | SRR3184299 | Pt27 (Pt27B) | pre | CR | UCLA | stranded | N | M | 83 | M1c | 548 / Alive | - | **no** (2nd biopsy) |
| GSM2069844 | SRR3184300 | Pt28 | pre | PR | UCLA | unstranded | N | M | 82 | M1c | 439 / Dead | - | yes |
| GSM2069845 | SRR3184301 | Pt29 | pre | PD | UCLA | unstranded | Y | M | 84 | M1c | 269 / Dead | - | yes |
| GSM2069846 | SRR3184302 | Pt31 | pre | PD | VIC | stranded | N | M | 47 | M1c | 704 / Alive | V600E | yes |
| GSM2069847 | SRR3184303 | Pt32 | pre | PD | VIC | stranded | Y | M | 47 | M1c | 171 / Dead | V600E | yes |
| GSM2069848 | SRR3184304 | Pt35 | pre | PR | VIC | stranded | Y | F | 65 | M1c | 427 / Alive | V600E | yes |
| GSM2069849 | SRR3184305 | Pt37 | pre | PR | VIC | stranded | Y | F | 70 | M1c | 364 / Alive | K483T, D594N | yes |
| GSM2069850 | SRR3184306 | Pt38 | pre | PR | VIC | stranded | Y | F | 57 | M1c | 448 / Alive | V600E | yes |

## Known caveats

- **Pt27 has two biopsies.** GSM2069842 is from the right upper arm and GSM2069843 from the right upper back. Both are CR, stranded and from UCLA. The paper deliberately kept both for its transcriptomic analysis ("the tumors may not share the same transcriptomic profile"). They are not independent patients, though. 02 keeps only GSM2069842 (the deeper library, 18.46e9 vs 17.44e9 bases); which one to keep is an arbitrary choice. [paper, Experimental Procedures; GEO]
- **Pt16 is on-treatment.** GSM2069836 is the only early on-treatment biopsy (PD, prior MAPKi). The paper included it among its 13 non-responders. 01 and 02 drop it, so local n (PD 12) differs from the paper's 13. The GEO series title says "pre-treatment melanomas" but still includes this sample. [paper; GEO]
- **Strandedness is confounded with site and response.** All VIC samples are stranded. Among the 27 pre-treatment samples, the stranded batch holds 2 PD, 3 PR and both Pt27 CR samples. With one Pt27 biopsy, CR has only one stranded sample, so the CR vs PD estimate rests mostly on 3 unstranded CR patients. Model strandedness, not site; site is nested within it. [run table; prior audit, confirmed]
- **Small CR group.** CR is only 4 patients (5 samples if Pt27 is counted twice).
- **Prior MAPKi is unbalanced.** Y in 5 of 12 pre-treatment PD, 6 of 10 PR and 0 of 5 CR samples. The paper links MAPKi-induced signatures (IPRES) to resistance, so prior MAPKi may be a mediator. It is estimable but left out of the 01/02 models. [run table; prior audit (verifier counts)]
- **Drug label mismatch.** GEO says Pembrolizumab for every sample, but the paper says pembrolizumab or nivolumab. Do not use `treatment` as a covariate. [GEO vs paper]
- **Strandedness is not in the paper.** The two library kits are documented only in GEO.
- **Odd survival values.** Pt14 has OS = 54 days with vital status "Alive", which suggests short follow-up or censoring. Pt8 has OS = NA. Age and OS are in GEO but not in the SRA run table. [GEO]
- **Stale 01 output.** The prior audit found a major bug: the `removeBatchEffect` design matrix (`design0`) was built from `colData(se)` in GSM order and applied to `lcpm` columns that had been reordered by group. The current working copy of 01 builds it from `y$samples` with a `stopifnot`, and 02 has the same fix. However, `results/PRJNA312948/rds-files/01/processed-se.rds` is dated 2025-11-16, which is earlier than both the fix and the current `se.rds` (2026-03-29). Its `logcounts` assay therefore comes from the old code and should not be used until 01 is re-rendered. The edgeR DE fit was not affected. [prior audit; file timestamps]
- **Small inconsistency inside the paper.** The text gives 21 responding and 17 non-responding WES tumors, but the Fig. 1B legend says responding n=20. This does not affect the RNA-seq set. [paper]

## Key findings of the original study

- Mutational load (nsSNVs) and predicted neoepitope load were higher in responders, but not significantly (median nsSNVs 495 vs 281, P=0.30). A high mutational load (top vs bottom third) was associated with longer overall survival. [paper, Results; Fig. 1A]
- Responding tumors were enriched for likely loss-of-function BRCA2 mutations: 6 of 21 responders vs 1 of 17 non-responders, Fisher P=0.002 against the background rate. [paper, Fig. 1E-G]
- Non-responding tumors more often showed high expression of mesenchymal transition genes (AXL, ROR2, WNT5A, LOXL2, TWIST2, TAGLN, FAP), immunosuppressive genes (IL10, VEGFA, VEGFC) and monocyte/macrophage chemokines (CCL2, CCL7, CCL8, CCL13). CDH1 was higher in responders. With a twofold median difference and nominal Mann-Whitney P ≤ 0.1 (no multiple-testing correction), 693 genes were called DEGs; only 3 survived FDR ≤ 0.25 (ALDH1L2, MFAP2, CDH1). [paper, Results; Experimental Procedures]
- T cell and IFN genes (CD8A/B, PD-L1, LAG3, IFNG, GZMA, PRF1) and IFN signatures were **not** higher in responders. [paper, Fig. 2A; Fig. S2]
- **IPRES signature.** A set of 26 co-enriched signatures (EMT, angiogenesis, hypoxia, wound healing, MAPKi-induced) was enriched in 9 of 13 non-responders vs 1 of 15 responders. It was not associated with response in an anti-CTLA-4 cohort, and it defines about a third of metastatic melanomas and subsets of other TCGA cancers. [paper, Fig. 2D; Fig. 3]
