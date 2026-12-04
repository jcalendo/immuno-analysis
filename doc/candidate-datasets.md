# Candidate immunotherapy RNA-seq datasets

This is the register of public bulk RNA-seq cohorts from patients treated with checkpoint
inhibitors that have response labels. It comes from a literature and SRA/GEO/ENA search done on
2026-12-01.

- **Open vs controlled access.** "Open" means the runs have `Consent = public` in the SRA run
  table, or are public ENA/DDBJ runs. ENA also lists dbGaP runs (e.g. PRJNA578192), so an ENA
  listing alone does not mean the data are open.
- **Conf.** "verified" means the accession was checked on GEO, SRA or ENA. "mem." means it is
  from memory and must be checked before use.
- **Library type matters for TE quantification.** Exome-capture libraries (TruSeq RNA Access /
  RNA Exome, Illumina RNA Prep with Enrichment) and targeted panels (HTG EdgeSeq, Oncomine) bias
  the TE signal or do not measure it at all.

**Library rule:** only whole-transcriptome RNA-seq (poly-A or total RNA) is used. ENA
`library_selection` often reports capture kits as `cDNA`, so check the GEO/paper protocol before
adding any backlog cohort. Backlog entries marked "check capture", FFPE cohorts, and anything
sequenced by Tempus, Caris or Foundation are likely to be capture.

Status values: `added-tier1` (being added now), `backlog-tier2` (good candidate for a later
round), `excluded: <reason>`.

## Already in the project

| BioProject | GEO | Study | Note |
|---|---|---|---|
| PRJNA312948 | GSE78220 | Hugo 2016, melanoma, anti-PD-1 | |
| PRJNA356761 | GSE91061 | Riaz 2017, melanoma, nivolumab | |
| PRJNA476140 | GSE115821 | **Auslander 2018** Nat Med (IMPRES), MGH melanoma | Not Gide 2019 |
| PRJNA498500 | GSE121810 | Cloughesy 2019, recurrent GBM, neoadjuvant pembrolizumab | Not Zhao 2019 (Zhao is PRJNA482620, Tier 1) |
| PRJNA693857 | GSE165278 | Zappasodi 2021 Nature, melanoma, anti-CTLA-4 | |
| PRJNA694637 | GSE165252 | van den Ende 2021, PERFECT, esophageal adenocarcinoma | |
| PRJNA753518 | GSE181815 | He 2021, thymic carcinoma, pembrolizumab | **Excluded Dec 2026**: Tempus xT RNA-seq (IDT xGen exome capture) |
| PRJNA762343 | GSE183924 | Mamdani 2021, esophageal/GEJ adenocarcinoma, adjuvant durvalumab | **Excluded Dec 2026**: TruSeq RNA Exome capture |

## Tier 1: being added (`added-tier1`)

Only whole-transcriptome RNA-seq (poly-A or total RNA) is accepted. Gide 2019 and the GSE202361
sarcoma cohort were first selected for Tier 1 and then excluded as capture libraries (see Excluded).

| BioProject | GEO / ENA | Study (PMID) | Tumor / ICI | RNA-seq n, timepoints | Layout / library | Labels | Conf. |
|---|---|---|---|---|---|---|---|
| PRJNA923698 | — | Campbell 2023 Cancer Cell 41:791 (CheckMate 064/067) | Melanoma: 72 cutaneous, 8 uveal, 3 acral, 3 mucosal; nivolumab / ipilimumab, sequential or combined | **55 RNA used** (CheckMate 064 only); 88 RNA in total (+160 WXS); pre / on / post | PE 2×51 HiSeq 2500; CheckMate 064 = Illumina Stranded mRNA (poly-A). The 33 CheckMate 067 runs are TruSeq RNA Exome capture and are **excluded** | BioSample `bor` (CR 5 / PR 23 / SD 16 / PD 44), `treatment`, `timepoint`, `subtype` | verified |
| PRJNA706446 | GSE168204 | Du 2021 Nat Commun (34654806) | Melanoma; anti-PD-1 / anti-PD-L1 / anti-PD-1 + anti-CTLA-4 | 27; PRE 10 / ON 17; frozen + FFPE | PE HiSeq 2000 (7) + NextSeq 500 (20) | GEO (R 9 / NR 18) | verified |
| PRJNA1224435 | GSE289743 | Nature 2025 (40836096) | Cutaneous SCC; anti-PD-1 | 83 FFPE; 17 pre / 66 post; 39 patients | PE NovaSeq, total RNA | GEO `response` (R 58 / NR 25) | verified |
| PRJEB25780 | ENA ERP107734 | Kim 2018 Nat Med (30013197) | Metastatic gastric cancer; pembrolizumab | 78 RNA runs / 45 patients; mostly pre | PE HiSeq 2500, TruSeq RNA v2 (polyA) | Paper supplement / TIDE (RECIST; MSI / EBV) | verified |
| PRJNA482620 | — | Zhao 2019 Nat Med (30742119) | GBM; nivolumab / pembrolizumab | 34 RNA (+57 WXS); pre / post | PE HiSeq 2000 | Paper supplement (R / NR) | verified |
| PRJNA557841 | GSE135222 | Jung 2019 Nat Commun (31537801) | NSCLC; anti-PD-1 / anti-PD-L1 | 27 pre | PE HiSeq 2500, total RNA | GEO PFS event + time | verified |

## Tier 2 backlog (`backlog-tier2`)

### Melanoma and other skin cancers

| Accession | Study (PMID) | Tumor / ICI | n, timepoints | Layout | Labels | Conf. |
|---|---|---|---|---|---|---|
| GSE281260 / PRJNA1182821 | — (no PMID in GEO) | Merkel cell carcinoma; 72 of 146 samples ICB-treated | pre 99 / post 19 / follow-up 28 (all samples) | SE NextSeq 500 | GEO `cpi orr` (0 = 40, 1 = 32, NA = 74) | verified |
| GSE162436 / PRJNA681864 | Baruch 2021 Science (33303685) | Anti-PD-1-refractory melanoma; FMT + anti-PD-1 | 18 tumor (9 patients) + 18 colon; pre / post | PE NovaSeq 6000 | GEO R / NR | verified |
| GSE202687 / PRJNA836946 | Kraehenbuehl 2022 Cancers (35681616) | Uveal melanoma; ADI-PEG20 + nivolumab + ipilimumab | 15 (30 runs) | PE NovaSeq 6000 | GEO `recist` (PD 12 / SD 3) | verified |
| GSE145996 / PRJNA608935 | Amato 2020 Cancers (32708981) | Melanoma; anti-PD-1 | 14 pre (42 runs) | SE HiSeq 2500 | Paper (not in GEO) | verified |
| GSE300793 / PRJNA1282115 | Pham 2026 JITC (42315253) | Stage III melanoma; adjuvant anti-PD-1 | 57 pre | PE NovaSeq | Paper (probably relapse, not RECIST) | verified |
| GSE213145 / PRJNA879332 | Hossain 2022 Front Immunol (36248850) | Melanoma; anti-PD-1 | 20 FFPE pre | SE HiSeq 2500 | Paper | verified |
| GSE274749 / PRJNA1147751 | Huang 2026 Sci Adv (43063269) | Metastatic melanoma; ICB | 23 pre | PE HiSeq 2000 | Paper | verified |
| GSE273583 / PRJNA1142462 | — | Melanoma; anti-CTLA-4 7, anti-PD-1 8, anti-PD-L1 1 | 16; innate vs acquired resistance | PE | No response labels in GEO | verified |
| GSE332987 / PRJNA1469599 | — | Melanoma; neoadjuvant pepinemab + ICI | 36 microdissected immune aggregates (not bulk tumor) | PE NovaSeq | GEO (R 18 / NR 11 / NA 8) | verified |

### Non-melanoma tumors

| Accession | Study (PMID) | Tumor / ICI | n, timepoints | Layout / library | Labels | Conf. |
|---|---|---|---|---|---|---|
| PRJEB60680 (ERP145745) | NCT04249739; medRxiv 2023 | Gastroesophageal adenocarcinoma; pembrolizumab + platinum/5FU | 128 RNA (+174 exome DNA); baseline / post-chemo / on pembrolizumab | PE NovaSeq 150; "PCR" selection (**check whether capture**) | Paper (ORR 67%) | verified (ENA) |
| GSE273829 / PRJNA1143431 | BIONIKK (NCT02960906) (42425076) | ccRCC; nivolumab ± ipilimumab (some arms TKI) | 92 | PE NovaSeq 100, total RNA, ~9 M read pairs | Paper | verified |
| GSE293952 / PRJNA1247487 | (42242232) | ccRCC; first-line IO + TKI | 61 pre | PE NovaSeq 150; frozen + FFPE | Paper | verified |
| GSE195832 / PRJNA802247 | Obradovic 2022 CCR (35262677) | HNSCC (oral cavity); neoadjuvant nivolumab | 64 tumor (32 pre / 32 post) + 22 fibroblast | PE NovaSeq 75 | Paper (28 annotated patients) | verified |
| GSE281729 / PRJNA1185379 | NCT03854032 (39585339) | HNSCC; neoadjuvant nivolumab ± IDO inhibitor | 67 (36 pre / 31 post) | PE NovaSeq 150, stranded polyA | Paper (pathologic response) | verified |
| GSE318645 / PRJNA1419709 | (42838943) | Recurrent GBM; nivolumab + ipilimumab | 47 tumor (+179 PBMC) | PE NovaSeq X, total RNA | OS in GEO; response in paper | verified |
| GSE264695 (SRP503636) | Cloughesy trial expansion cohort | Recurrent GBM; neoadjuvant pembrolizumab | 20 | PE HiSeq 3000, total RNA | Paper (survival) | verified |
| GSE343570 / PRJNA1511889 | Randomized phase 2 | Metastatic NSCLC; pembrolizumab ± vorinostat | 67 (32 pre / 35 on, day 14–21) | PE NextSeq 2000 75 | Paper | verified |
| GSE253564 + GSE248378 | (38401548, 38114518) | Early NSCLC; neoadjuvant durvalumab ± SBRT | 32 + 29 FFPE resections (likely overlapping) | PE NovaSeq, polyA | Paper (MPR / pCR) | verified |
| GSE283829 / PRJNA1195840 | (39743139) | NSCLC; ICI | 27 | PE NovaSeq, total RNA | GEO, in the "disease stage" field (CR 7 / SD 10 / PD 10) | verified |
| GSE292421 / PRJNA1238043 | (42258951) | 44 NSCLC + 6 melanoma + 1 SCLC; ICB | 51 FFPE | PE NovaSeq X; polyA 30 / rRNA-depleted 21 | Paper | verified |
| GSE179351 (SRP326688) | Parikh 2021 Nat Cancer (35122060) | MSS CRC 32 + pancreatic 22; radiation + ipilimumab / nivolumab | 54 | PE NextSeq 75, total RNA | Paper (few responders) | verified |
| GSE235919 | (37563240) | RAS-mutant MSS CRC; durvalumab + tremelimumab + FOLFOX | 34 | PE NextSeq 75 | GEO (CR 6 / PR 17 / SD 11) | verified |
| PRJEB40416 (ERP124054) | Probably Kwon 2021 Cancer Discov | MSI-H gastric; pembrolizumab | 47 RNA (+58 exome DNA) | Mostly PE HiSeq 2500; "PCR" selection (**capture likely**) | Paper | ENA verified; paper link unverified |
| PRJEB43396 (ERP127356) | Ceralasertib + durvalumab phase 2 | Gastric; durvalumab + ATR inhibitor | 52 RNA | PE HiSeq 2500 100 (**check capture**) | Paper (ORR 22.6%) | verified (ENA) |
| GSE285963 / PRJNA1207067 | (41362708) | HCC; atezolizumab + bevacizumab | 84 (73 pre) | PE NovaSeq 150, SMART-Seq stranded | Paper | verified |
| GSE202069 / PRJNA834139 | (35842234) | HCC; anti-PD-1 (17 tumors) | 41 tumor + 25 adjacent normal | PE NovaSeq 150, polyA | Unclear | verified |
| GSE215011 | (38307859) | HCC; nivolumab | 10 | PE HiSeq 2000 150 | GEO (R 5 / NR 5) | verified |
| GSE241876 / PRJNA1010464 | (37882661) | Metastatic TNBC; carboplatin + nab-paclitaxel + pembrolizumab | 19 (15 pre / 4 post) | PE HiSeq 4000 100, polyA | GEO (CR 2 / PR 9 / SD 4 / PD 4) + OS / PFS | verified |
| GSE261380 | — | ER+ breast cancer; pembrolizumab | 12 | — | GEO (PR 5 / SD 4 / PD 2) | verified |
| GSE222932 / PRJNA924049 | (36928921) | Urothelial cancer after prior ICI; guadecitabine + atezolizumab | 22 (pre / post) | PE NovaSeq 75, total RNA | Paper | verified |
| GSE225066 / PRJNA933649 | NEODURVARIB (40298406) | MIBC; neoadjuvant durvalumab + olaparib | 26 FFPE (16 TURBT / 10 cystectomy) | PE HiSeq 4000 150 | Paper (pCR) | verified |
| GSE210287 / PRJNA865104 | (36385142) | HPV-negative HNSCC; SBRT + durvalumab | 22 (12 pre / 10 post) | SE NextSeq 50 | GEO (R 13 / NR 9) | verified |
| GSE179730 / PRJNA744780 | (34755131) | Oral cavity SCC; neoadjuvant nivolumab | 23 (11 pre / 11 post / 1 recurrence) | PE NovaSeq 130, total RNA | Paper | verified |
| GSE284162 | — | Tongue SCC; neoadjuvant chemo + anti-PD-1 | 12 pre | PE NovaSeq / DNBSEQ 150 | GEO (ORR yes 8 / no 4; MPR yes 4 / no 8) | verified |
| GSE306800 | (40932382) | HPV+ HNSCC; durvalumab + metformin | 18 (9 pre / 9 post) | PE NovaSeq 150 | Paper | verified |
| GSE274983 / PRJNA1148672 | (39395787) | Pleural mesothelioma; nivolumab ± ipilimumab | 18 | PE NovaSeq 150 | Agent / SMRP in GEO; outcome in paper | verified |
| GSE213065 / PRJNA878921 | (38429415) | Soft-tissue sarcoma; chemo and/or ICI | 87 (54 patients, 17 treatment groups) | PE NovaSeq 150 | Paper | verified |
| PRJDB13099 (DRP008249) | — | MSI-H / dMMR solid tumors; ICI | 36 | PE NovaSeq 150 | Unverified | SRA verified |
| GSE319884 (+ related GSE285619, 60) | — | Pan-cancer; ICI | 41 | — | GEO BOR (CR 5 / PR 12 / SD 14 / PD 6) | verified |
| GSE302752 | — | Pan-cancer incl. melanoma; urelumab + nivolumab | 76 | polyA | Check | verified |
| GSE295599 | — | Low-dose radiation + IO | 29 | — | Check | verified |
| PRJNA999721 | — | NSCLC; atezolizumab + SABR | 40 | — | Check | verified |
| PRJNA1275863 | — | Thai NSCLC; mixed treatments | 61 | — | Check | verified |
| GSE102661 | — | RCC | 12 | — | Check | verified |
| PRJNA566392 | — | GBM case study | small | — | — | verified |
| GSE271757 / GSE227666 / GSE318308 / PRJNA770873 | — | Ovarian; ICI-containing regimens | 97 / 109 / 75 / 49 | PRJNA770873 polyA | GSE318308: clinical benefit in the GEO description | verified |
| PRJEB42904 | — | SCLC | 24 RNA | — | Unclear whether ICI was given | verified |

## Excluded

| Accession | Reason |
|---|---|
| PRJNA564119 (GSE136961, Hwang 2020) | `excluded: targeted panel`: Oncomine targeted RNA panel on Ion Torrent S5 XL, single-end; NSCLC anti-PD-1 (durable D## vs non-durable N##); 11 of 21 raw files missing. A partial download is in `data/00_fastq/PRJNA564119` (two blank URLs in `download.sh`). |
| PRJNA578152 (GSE139050) | `excluded: off-scope/small`: HER2-negative breast cancer, durvalumab + bevacizumab, n = 6 (3 R / 3 NR). A partial download is in `data/00_fastq/PRJNA578152`. |
| PRJEB23709 (Gide 2019, ERP105482) | `excluded: exome capture`: TruSeq RNA Access on FFPE (paper key resources table, RS-301-2001/2002). Labels were obtainable from Tables S1/S2 (ars.els-cdn.com …S1535610819300376-mmc2/mmc3.xlsx). |
| PRJNA835711 (GSE202361, Roland 2024 sarcoma) | `excluded: exome capture`: SureSelect XT library with Human All Exon capture (paper Methods; GEO says polyA). GEO also lacks patient IDs. |
| PRJNA923698, CheckMate 067 subset (33 runs) | `excluded: exome capture`: TruSeq RNA Exome (ENA `Hybrid Selection`). The CheckMate 064 runs are kept. |
| PRJNA753518 (GSE181815, already processed) | `excluded: exome capture`: Tempus xT RNA-seq (IDT xGen Exome panel). |
| PRJNA762343 (GSE183924, already processed) | `excluded: exome capture`: TruSeq RNA Exome. |
| GSE126044 / PRJNA520852 (Cho 2020 NSCLC) | `excluded: exome capture` (TruSeq RNA Access). Otherwise good: GEO R 5 / NR 11. |
| GSE302495 / PRJNA1291082 (resectable HCC, nivolumab + ipilimumab) | `excluded: exome capture` (Illumina RNA Prep with Enrichment) |
| GSE206422 (ovarian) | `excluded: exome capture` |
| POPLAR / OAK (EGAS00001005013) | `excluded: controlled + exome capture` |
| GSE159067 (Foy HNSCC), GSE161537 (NSCLC), GSE303300 (cervical), GSE162520 | `excluded: HTG EdgeSeq targeted panel` |
| GSE110390 (Higgs, durvalumab) | `excluded: ~2k reads per sample` |
| GSE328930 (DUTRENEO, bladder) | `excluded: ~1 M SE reads, likely 3′ sequencing` |
| GSE189926 (gastric) | `excluded: sorted CD45+ cells, not bulk tumor` |
| GSE219251 | `excluded: sorted CD8 T cells` |
| GSE173839 (TNBC durvalumab), GSE194040 (I-SPY2) | `excluded: microarray` |
| GSE120575 (Sade-Feldman), GSE176021/176022 (CheckMate 159) | `excluded: single-cell` |
| PRJNA648116 (Grasso 2020), PRJNA1213138 (mucosal) | `excluded: cell lines` |
| GSE100797 | `excluded: adoptive T-cell therapy, not ICI` |
| GSE159237 | `excluded: only 3 of 25 samples are melanoma` |
| GSE226869 | `excluded: n = 4` |
| GSE244982 (Lauss 2024), GSE243238 (Augustin 2023, acral), GSE294272, GSE282471, GSE235092 (Merkel), GSE190265, GSE218989, GSE176307 (urothelial), GSE245372 / GSE212525 (RCC), GSE319641 (NeoTRIP), GSE225078 (TNBC), GSE213331 (rectal) | `excluded: no raw data deposited (processed only)` |
| GSE205506 (dMMR CRC) | `excluded: raw data on request` |

### Controlled access

All are `excluded: controlled`. Some could be applied for through dbGaP, EGA or GSA.

| Dataset | Archive |
|---|---|
| Liu 2019 Nat Med, melanoma (PRJNA578192/3) | dbGaP phs001919 (verified) |
| Van Allen 2015, melanoma anti-CTLA-4 | RNA in dbGaP phs000452 (mem.); only WXS in SRA (PRJNA306069) |
| Sade-Feldman 2017 bulk (PRJNA398303) | DS-MSC consent (verified) |
| Freeman 2022 Cell Rep Med (PRJNA776381) | dbGaP phs002683 (verified) |
| PRJNA716380 (48 RNA, ICB markers) | dbGaP phs002388 (verified) |
| Uveal immunogenomics (PRJNA989355, 200 RNA) | GRU consent (verified) |
| PRJNA1422197 (303 RNA, ICI resistance proteogenomics) | GRU consent (verified) |
| SWOG S1616 (PRJNA1263048) / S1512 (WXS only) | dbGaP phs004054 / phs004123 (verified) |
| Cryoablation + ICI (PRJNA1085015) | dbGaP phs003579 (verified) |
| Rozeman OpACIN-neo; Newell neoadjuvant | EGA (mem.) |
| Mariathasan 2018, IMvigor210 (urothelial, ~348) | EGA EGAS00001002556 (mem.); counts + labels in the `IMvigor210CoreBiologies` R package |
| Braun 2020 (RCC, CheckMate 009/010/025) | EGA EGAS00001004290/1/2; normalized data + labels in the supplement |
| Miao 2018 (RCC) | dbGaP phs001493 |
| Ravi 2023 (NSCLC, SU2C-MARK, ~152 RNA) | dbGaP phs002822 |
| Snyder 2017 (urothelial) | Processed data on Zenodo 10.5281/zenodo.546110; raw possibly dbGaP phs001743 (unverified) |
| IMbrave150 / GO30140 (HCC) | EGA EGAD00001008128 |
| Damrauer 2022 (urothelial, BCAN) | cBioPortal `blca_bcan_hcrn_2022`, processed only |
| GSE207422 (NSCLC), GSE266919 (TNBC), GSE241934 (NEOTIDE NSCLC), GSE235863 (HCC), most Chinese chemo-IO ESCC cohorts | China GSA-Human (HRA, controlled) |
| GSE272346 (HCC neoadjuvant) | dbGaP phs003672 |
| GSE345048 (inflammatory breast cancer) | dbGaP phs004886 |
| GSE341672 (MEDIOLA TNBC, 160) | EGA EGAS50000002019 |
| Pender (POG pan-cancer) | EGA (mem.) |

## Not found / unresolved

- No public accession was found for Abril-Rodriguez, Cui 2021, Blank/Nathanson, Rose 2021, Lee,
  CheckMate 159 bulk or NADIM. "Zhang/Yang HCC" did not resolve to one dataset.
- No Chinese acral or mucosal melanoma ICI RNA-seq cohort was found in GEO/SRA. These cohorts,
  if deposited, are likely in GSA-Human, which was not searched directly.
- Basal cell carcinoma: only Yost 2019 single-cell data.
