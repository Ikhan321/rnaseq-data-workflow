{{ config(materialized='view') }}

with annotation as (
    select *
    from {{ ref('stg_annotation') }}
),

expression as (
    select *
    from {{ ref('stg_expression') }}
),

foldchange as (
    select *
    from {{ ref('stg_foldchange') }}
),

mutant_b_down as (
    select gene_id
    from {{ ref('stg_mutant_b_downregulated') }}
),

mutant_b_up as (
    select gene_id
    from {{ ref('stg_mutant_b_upregulated') }}
),

mutant_a_down as (
    select gene_id
    from {{ ref('stg_mutant_a_downregulated') }}
),

mutant_a_up as (
    select gene_id
    from {{ ref('stg_mutant_a_upregulated') }}
),

wt_down as (
    select gene_id
    from {{ ref('stg_wt_downregulated') }}
),

wt_up as (
    select gene_id
    from {{ ref('stg_wt_upregulated') }}
)

select
    f.gene_id as gene_id,

    coalesce(a.gene_name, e.gene_name) as gene_name,
    a.gene_description,
    a.tf_family,
    a.gene_biotype,
    a.kegg_pathway_name,
    a.kog_description,
    a.range_value,
    a.range_percent,
    a.sum_value,
    a.average_value,
    a.express_value,

    -- Expression can have multiple condition rows for each gene.
    e.condition,
    e.expression_value,

    -- Processed fold-change results
    f.fc_wt_stress_vs_control,
    f.padj_wt_stress_vs_control,
    f.fc_mutant_a_stress_vs_control,
    f.padj_mutant_a_stress_vs_control,
    f.fc_mutant_b_stress_vs_control,
    f.padj_mutant_b_stress_vs_control,

    -- Existing flag fields
    case when mutant_b_down.gene_id is not null then true else false end
        as mutant_b_downregulated,
    case when mutant_b_up.gene_id is not null then true else false end
        as mutant_b_upregulated,

    case when mutant_a_down.gene_id is not null then true else false end
        as mutant_a_downregulated,
    case when mutant_a_up.gene_id is not null then true else false end
        as mutant_a_upregulated,

    case when wt_down.gene_id is not null then true else false end
        as wt_downregulated,
    case when wt_up.gene_id is not null then true else false end
        as wt_upregulated

from foldchange f
left join annotation a
    on f.gene_id = a.gene_id
left join expression e
    on f.gene_id = e.gene_id
left join mutant_b_down
    on f.gene_id = mutant_b_down.gene_id
left join mutant_b_up
    on f.gene_id = mutant_b_up.gene_id
left join mutant_a_down
    on f.gene_id = mutant_a_down.gene_id
left join mutant_a_up
    on f.gene_id = mutant_a_up.gene_id
left join wt_down
    on f.gene_id = wt_down.gene_id
left join wt_up
    on f.gene_id = wt_up.gene_id
