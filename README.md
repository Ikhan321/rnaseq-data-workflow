# RNA-seq data workflow

A workflow that turns RNA-seq result files into clean, documented tables with Python, SQL and dbt. It was my final project in a data analytics course in 2026.

## About the data

**This repository holds code and documentation only.** The original dataset has limited access, so the data, the results, the dashboards and the names of the plant lines and the treatment are left out. The code uses general names instead:

| Name in the code | Meaning |
| --- | --- |
| `WT` | wild type |
| `mutant_a`, `mutant_b` | two mutant lines |
| `control`, `stress` | two growth conditions |

To try the workflow, `python/00_make_example_data.py` writes a small input file with made-up values. Results from it have no biological meaning.

## Questions behind the project

- Which genes change under stress in each line?
- How often do genes change in the same direction in two lines?
- Which gene families and pathways appear among the genes that respond?

## Workflow

1. **Load and clean in Python:** choose and rename columns, convert numbers, reshape the expression values into a long table.
2. **Explore:** distributions, correlation, volcano plots, PCA and a heatmap.
3. **Prepare the tables:** check the number of columns in each row and mark placeholder values (`.`, `-`, empty) as missing.
4. **Model with SQL and dbt:** staging models clean identifiers and merge repeated genes. Marts join expression, fold changes and annotation.
5. **Test pathways:** hypergeometric test for KEGG pathways with Benjamini-Hochberg correction and a defined gene background.

The original project also had Tableau dashboards. They are not included because they contain the data.

## Folders

| Folder | Content |
| --- | --- |
| `python/` | scripts and notebooks, numbered in the order of use |
| `models/` | dbt models: sources, staging and marts |
| `docs/data_dictionary.md` | meaning and type of the columns |
| `data/`, `seeds/` | empty here, filled when you run the workflow |

## How to run it

You need Python and a PostgreSQL database. Copy `profiles.yml.example` to `profiles.yml` and set `PGHOST`, `PGUSER`, `PGPASSWORD` and `PGDATABASE` in your shell.

```bash
pip install -r requirements.txt
cd python
python 00_make_example_data.py
# run notebooks 01, 02 and 03
python 04_clean_seeds.py
# run notebook 05
python 06_load_tables.py
cd ..
dbt run --profiles-dir .
psql -c "\copy (select * from rnaseq.mart_kegg_enrichment_input) to data/processed/mart_kegg_enrichment_input.csv csv header"
# run notebook 07
```

## Limits

- The input holds mean values for each condition. A direct test of whether two lines respond differently needs the values of every sample and a model with an interaction term.
- RNA-seq measures RNA. It does not show protein amount or activity.
- Pathway and gene family labels depend on the annotation. They give context and do not prove a mechanism.

## Author

Dr. Imran Khan, [github.com/Ikhan321](https://github.com/Ikhan321)
