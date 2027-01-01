{{ config(materialized='view') }}

with cleaned as (
    select
        "Gene_ID",
        "fc_wt_stress_vs_control",
        "padj_wt_stress_vs_control",
        "fc_mutant_a_stress_vs_control",
        "padj_mutant_a_stress_vs_control",
        "fc_mutant_b_stress_vs_control",
        "padj_mutant_b_stress_vs_control",
        row_number() over (partition by "Gene_ID" order by "Gene_ID") as rn
    from {{ source('raw', 'foldchange_raw') }}
)

select
    "Gene_ID"::text as gene_id,
    "fc_wt_stress_vs_control"::float as fc_wt_stress_vs_control,
    "padj_wt_stress_vs_control"::float as padj_wt_stress_vs_control,
    "fc_mutant_a_stress_vs_control"::float as fc_mutant_a_stress_vs_control,
    "padj_mutant_a_stress_vs_control"::float as padj_mutant_a_stress_vs_control,
    "fc_mutant_b_stress_vs_control"::float as fc_mutant_b_stress_vs_control,
    "padj_mutant_b_stress_vs_control"::float as padj_mutant_b_stress_vs_control
from cleaned
where rn = 1
