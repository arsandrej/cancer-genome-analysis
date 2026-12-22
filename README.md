# Cancer type classification from gene and protein expression

Final project for the Introduction to Data Science course at FINKI (2026).

Four notebooks on public TCGA and TCPA data. Three classify cancer type from RNA-seq or protein (RPPA) measurements and rank the most influential genes or proteins. The fourth looks at which proteins respond most often in a miRNA perturbation screen.

The full report, in Macedonian, is in [docs/report_mk.pdf](docs/report_mk.pdf) and documents my approach. The work is also documented step by step in the notebooks.

## Layout

| Path | Contents |
|---|---|
| `notebooks/` | The four analysis notebooks, with saved outputs |
| `data/raw/` | Source datasets: metadata and labels are in git, large data files are not |
| `data/reference/` | Gene and antibody name lookup tables |
| `results/tables/` | CSV tables written by the notebooks |
| `scripts/` | Helpers that print dataset headers and metadata |
| `docs/` | Report |

`results/tables/top_genes_per_cancer_type_tcga_folder.csv` is an earlier copy of `top_genes_per_cancer_type.csv`. No notebook reads or writes it.

## Data

Download these files and place them exactly here:

| File | Source |
|---|---|
| `data/raw/TCGA-PANCAN-HiSeq-801x20531/data.csv` (206 MB) | [UCI, dataset 401](https://archive.ics.uci.edu/dataset/401/gene+expression+cancer+rna+seq) |
| `data/raw/CONTRIB-TCPA00000001-1/CONTRIB-TCPA00000001-1.csv` | [TCPA downloads](https://tcpa.drbioright.org/landing/downloads.html) |
| `data/raw/CONTRIB-TCPA00000002/CONTRIB-TCPA00000002.csv` | [TCPA downloads](https://tcpa.drbioright.org/landing/downloads.html) |
| `data/raw/CONTRIB-TCPA00000006-1/CONTRIB-TCPA00000006-1.csv` | [TCPA downloads](https://tcpa.drbioright.org/landing/downloads.html) |
| `data/raw/CONTRIB-TCPA00000006-2/CONTRIB-TCPA00000006-2.csv` | [TCPA downloads](https://tcpa.drbioright.org/landing/downloads.html) |
| `data/raw/CONTRIB-TCPA00000009/CONTRIB-TCPA00000009.csv` | [TCPA downloads](https://tcpa.drbioright.org/landing/downloads.html) |

The other `CONTRIB-TCPA*` folders hold metadata for datasets that were considered but not used.

The antibody reference file comes from the [NCI GDC](https://api.gdc.cancer.gov/v0/data/62647302-b4d3-4a81-a7c0-d141f5dbd300).

## Running

```bash
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
jupyter lab
```

The notebooks do not depend on each other. Suggested order:

1. `01_tcga_rnaseq_classification.ipynb`: 5 cancer types from RNA-seq
2. `02_tcpa_pancancer_classification.ipynb`: 11 cancer types from protein levels
3. `03_tcpa_gi_classification.ipynb`: colon, stomach and liver from protein levels
4. `04_mirna_screen_protein_hubs.ipynb`: miRNA perturbation screen

Running a notebook overwrites its tables in `results/tables/`. Notebooks 01–03 need internet access: they send gene lists to [Enrichr](https://maayanlab.cloud/Enrichr/), whose results can change over time.

## Results (as saved in the notebooks)

Best model on the held-out 20% test set:

| Notebook | Samples | Model | Accuracy | Macro F1 | AUROC |
|---|---|---|---|---|---|
| 01 RNA-seq | 801 | Random Forest | 0.988 | 0.989 | 1.000 |
| 02 Protein, 11 types | 3,467 | Logistic Regression | 0.944 | 0.915 | 0.995 |
| 03 Protein, GI | 331 | SVM (RBF) | 0.955 | 0.919 | 0.977 |

Notebook 04 reports 13 hub proteins from 879 miRNAs and 134 proteins. No pathway passes FDR correction (lowest q = 0.281).

## Data licences

The source datasets keep their own terms. `CONTRIB-TCPA00000009` is licensed under CC BY 4.0; see the `LICENSE` file in its folder.
