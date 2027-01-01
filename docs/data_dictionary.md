**DATA DICTIONARY - RNA-seq data workflow**


1. **Gene Annotation Columns**


| Column                                      | Description                              | Type    | Usage                             |
| ------------------------------------------- | ---------------------------------------- | ------- | --------------------------------- |
| **Gene_ID**                           | Unique gene identifier  | string  | Key column for merging, filtering |
| **gene_name**                         | Short gene name (if available)           | string  | Display in dashboards             |
| **gene_description**                  | Functional description                   | string  | Biological interpretation         |
| **tf_family**                         | Transcription factor family              | string  | Optional grouping                 |
| **gene_biotype**                      | Gene type (protein-coding, etc.)         | string  | Filtering                         |
| **kegg_pathway_name**                 | KEGG pathway annotation                  | string  | Pathway dashboard                 |
| **KOG Description**                   | Functional category                      | string  | KOG dashboard                     |
| **range, Range%, sum, Avrg, express** | Precomputed summary stats                | numeric | Optional, not core to analysis    |


2. **Raw Expression Columns (FPKM)**

These are the **actual expression values** under control and stress conditions.

**WT**

| Column                      | Description                | Type  |
| --------------------------- | -------------------------- | ----- |
| **fpkm_WT_avg**       | WT expression under control    | float |
| **fpkm_WT_stdeva**    | WT control standard deviation  | float |
| **fpkm_WT_stress_avg**    | WT expression under stress   | float |
| **fpkm_WT_stress_stdeva** | WT stress standard deviation | float |

***mutant_a***


| Column                        | Description                  | Type  |
| ----------------------------- | ---------------------------- | ----- |
| **fpkm_mutant_a_control_avg**     | mutant_a expression under control    | float |
| **fpkm_mutant_a_control_stdeva**  | mutant_a control standard deviation  | float |
| **fpkm_mutant_a_stress_avg**    | mutant_a expression under stress   | float |
| **fpkm_mutant_a_stress_stdeva** | mutant_a stress standard deviation | float |

**WT tissues (optional)**


| Column                  | Description         |
| ----------------------- | ------------------- |
| **fpkm_WT_shoot_avg** | WT shoot expression |
| **fpkm_WT_root_avg** | WT root expression  |


3. **Differential Expression Columns (log2 Fold Change)**

These are the  **core analysis columns** .

### **WT: stress vs control**

| Column                                    | Description              |
| ----------------------------------------- | ------------------------ |
| **fpkm_WT_stress_vs_WT_control_log2foldchange** | WT fold change (stress vs control) |
| **fpkm_WT_stress_vs_WT_control_pvalue**         | WT p-value               |
| **fpkm_WT_stress_vs_WT_control_padjust**        | WT adjusted p-value      |

## ***mutant_a*: stress vs control**

| Column                                        | Description                |
| --------------------------------------------- | -------------------------- |
| **fpkm_mutant_a_stress_vs_mutant_a_control_log2foldchange** | mutant_a fold change (stress vs control) |
| **fpkm_mutant_a_stress_vs_mutant_a_control_pvalue**         | mutant_a p-value               |
| **fpkm_mutant_a_stress_vs_mutant_a_control_padjust**        | mutant_a adjusted p-value      |

## *mutant_b*: stress vs control

| Column                                        | Description                |
| --------------------------------------------- | -------------------------- |
| **fpkm_mutant_b_stress_vs_mutant_b_control_log2foldchange** | mutant_b fold change (stress vs control) |
| **fpkm_mutant_b_stress_vs_mutant_b_control_pvalue**         | mutant_b p-value               |
| **fpkm_mutant_b_stress_vs_mutant_b_control_padjust**        | mutant_b adjusted p-value      |


4. **Genotype Comparison Columns**

**mutant_b vs WT**

| Column                                     | Description          |
| ------------------------------------------ | -------------------- |
| **fpkm_mutant_b_control_vs_WT_control_log2foldchange** | mutant_b vs WT under control |
| **fpkm_mutant_b_control_vs_WT_control_pvalue**         | p-value              |
| **fpkm_mutant_b_control_vs_WT_control_padjust**        | adjusted p-value     |

***mutant_a* vs WT**

| Column                                     | Description          |
| ------------------------------------------ | -------------------- |
| **fpkm_mutant_a_control_vs_WT_control_log2foldchange** | mutant_a vs WT under control |
| **fpkm_mutant_a_control_vs_WT_control_pvalue**         | p-value              |
| **fpkm_mutant_a_control_vs_WT_control_padjust**        | adjusted p-value     |

***mutant_b vs mutant_a***

| Column                                       | Description            |
| -------------------------------------------- | ---------------------- |
| **fpkm_mutant_b_control_vs_mutant_a_control_log2foldchange** | mutant_b vs mutant_a under control |
| **fpkm_mutant_b_control_vs_mutant_a_control_pvalue**         | p-value                |
| **fpkm_mutant_b_control_vs_mutant_a_control_padjust**        | adjusted p-value       |

5. **Root vs Shoot (WT only)**

| Column                                   | Description      |
| ---------------------------------------- | ---------------- |
| **fpkm_WT_shoot_vs_WT_root_log2foldchange** | WT shoot vs root |
| **fpkm_WT_shoot_vs_WT_root_pvalue**         | p-value          |
| **fpkm_WT_shoot_vs_WT_root_padjust**        | adjusted p-value |
