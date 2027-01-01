"""Write a small, made-up input file so that the workflow can be run.

All genes, names and values are random. Nothing comes from a real experiment.
Run from the python/ folder:  python 00_make_example_data.py
"""
from pathlib import Path

import numpy as np
import pandas as pd

rng = np.random.default_rng(1)
n = 400
groups = ["WT", "mutant_a", "mutant_b"]
pathways = [(f"path{i:02d}", f"Example pathway {i}") for i in range(1, 9)]

df = pd.DataFrame({"Gene_ID": [f"GENE{i:05d}" for i in range(1, n + 1)]})
df["gene_name"] = [f"name{i}" if i % 3 else "." for i in range(1, n + 1)]
df["gene_description"] = "made-up description, for testing only"
df["tf_family"] = rng.choice([".", "-", "FamilyA", "FamilyB"], n)
df["gene_biotype"] = "protein_coding"
pick = rng.integers(0, len(pathways), n)
df["kegg_pathway_id"] = [pathways[i][0] for i in pick]
df["kegg_pathway_name"] = [pathways[i][1] for i in pick]
df["kegg_pathway_gene_id"] = df["Gene_ID"].str.lower()
df["KOG ID"] = rng.choice(["KOG0001", "KOG0002", "."], n)
df["KOG Description"] = rng.choice(["Transport", "Metabolism", "."], n)
for column in ["range", "Range%", "sum", "Avrg", "express"]:
    df[column] = rng.random(n).round(3)

base = rng.lognormal(2, 1, n)


def add_test(prefix):
    fold = rng.normal(0, 1.3, n)
    p = np.exp(-np.abs(fold) * rng.uniform(1, 6, n))
    df[f"{prefix}_log2foldchange"] = fold.round(4)
    df[f"{prefix}_pvalue"] = p
    df[f"{prefix}_padjust"] = np.clip(p * 1.5, 0, 1)
    return fold


for g in groups:
    fold = add_test(f"fpkm_{g}_stress_vs_{g}_control")
    control = "fpkm_WT" if g == "WT" else f"fpkm_{g}_control"
    df[f"{control}_avg"] = base
    df[f"{control}_stdeva"] = base * 0.1
    df[f"fpkm_{g}_stress_avg"] = base * 2 ** fold
    df[f"fpkm_{g}_stress_stdeva"] = base * 0.1
for tissue in ["shoot", "root"]:
    df[f"fpkm_WT_{tissue}_avg"] = base
    df[f"fpkm_WT_{tissue}_stdeva"] = base * 0.1
for prefix in [
    "fpkm_mutant_b_control_vs_WT_control",
    "fpkm_mutant_a_control_vs_WT_control",
    "fpkm_mutant_b_control_vs_mutant_a_control",
    "fpkm_WT_shoot_vs_WT_root",
]:
    add_test(prefix)

# Repeat some genes with a second pathway, as happens in real annotation files.
extra = df.sample(40, random_state=1).copy()
extra["kegg_pathway_id"], extra["kegg_pathway_name"] = pathways[0]
df = pd.concat([df, extra], ignore_index=True)

target = Path("../data/raw/expression_and_annotation.xlsx")
target.parent.mkdir(parents=True, exist_ok=True)
df.to_excel(target, sheet_name="annotation", index=False)
print(f"Saved {len(df)} made-up rows to {target}")
