## Transposable element quantification in immunotherapy treated patient samples

### Datasets (NCBI BioProject)

Individual run-info information for each experiment can be found in the 
[doc/](https://github.com/jcalendo/immuno-analysis/tree/main/doc) folder.

- PRJNA312948 
    - Melanoma biopsies
    - anti-PD1 (Pembrolizumab)
    - 28 BioSamples
- PRJNA356761
    - Melanoma 
    - anti-PD1 (Nivolumab)
    - 109 BioSamples
- PRJNA476140
    - Melanoma
    - anti-PD1, anti-CTLA4
    - 37 BioSamples
- PRJNA498500
    - Glioblastoma
    - anti-PD1
    - 29 BioSamples
- PRJNA693857
    - Melanoma
    - anti-CTLA4
    - 22 BioSamples
- PRJNA694637
    - Esophageal adenocarinoma
    - anti-PD1
    - 77 BioSamples
- PRJNA753518
    - Thymus tissue
    - anti-PD1
    - 26 BioSamples
    - **Excluded (Dec 2026): Tempus xT RNA-seq, IDT xGen exome capture. Not whole-transcriptome RNA-seq; processed outputs kept on disk**
- PRJNA762343
    - Esophageal and Gastroesophageal
    - anti-PD1
    - 37 BioSamples
    - **Excluded (Dec 2026): TruSeq RNA Exome capture. Not whole-transcriptome RNA-seq; processed outputs kept on disk**


#### Added December 2026 (scripts and download lists prepared; see `scripts/NEW_COHORTS.md`)

- PRJNA923698 (Campbell 2023, CheckMate 064/067)
    - Melanoma
    - anti-PD1 (Nivolumab), anti-CTLA4 (Ipilimumab); sequential, combination or monotherapy
    - 55 BioSamples (CheckMate 064 only; the CheckMate 067 exome-capture runs are excluded)
- PRJNA706446 (Du 2021)
    - Melanoma
    - anti-PD1, anti-PD-L1, anti-PD1 + anti-CTLA4
    - 27 BioSamples
- PRJNA1224435 (cSCC, Nature 2025)
    - Cutaneous squamous cell carcinoma
    - anti-PD1 (Cemiplimab, neoadjuvant)
    - 83 BioSamples
- PRJEB25780 (Kim 2018)
    - Metastatic gastric cancer
    - anti-PD1 (Pembrolizumab)
    - 78 BioSamples (45 tumours + 33 matched normals)
- PRJNA482620 (Zhao 2019)
    - Glioblastoma
    - anti-PD1 (Nivolumab or Pembrolizumab)
    - 34 BioSamples
- PRJNA557841 (Jung 2019)
    - Non-small cell lung carcinoma
    - anti-PD1/PD-L1
    - 27 BioSamples

Only whole-transcriptome RNA-seq (poly-A or total RNA) is used; capture-based and targeted
libraries are excluded. Further candidate datasets (backlog, excluded and controlled-access) are listed in
`doc/candidate-datasets.md`.

### Workflow

A Snakefile is softlinked into each project directory with the analysis workflow steps. Briefly,
raw reads were downloaded from SRA. Run-level data for each experiment is coordinated with a 
samples.csv file. FASTQ files for each run are trimmed and quality filtered using fastp. Trimmed
reads are quantified against the [rmskProfiler](https://github.com/coriell-research/rmskProfiler) 
custom genome using 30 Gibbs resamples correcting for GC, position, and seq biases and including
the `--dumpEq` option. The Gibbs resampled counts are then imported into SummarizedExperiment
objects using `rmskProfiler::importQuants()`. The resulting SummarizedExperiment objects are 
serialized and saved in .rds formatted files for each experiment.


