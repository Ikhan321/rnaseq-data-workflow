{{ config(materialized='view') }}

select
    f.gene_id,
    f.fc_wt_stress_vs_control,
    f.padj_wt_stress_vs_control,
    f.fc_mutant_a_stress_vs_control,
    f.padj_mutant_a_stress_vs_control,
    f.fc_mutant_b_stress_vs_control,
    f.padj_mutant_b_stress_vs_control
from {{ ref('stg_foldchange') }} as f
