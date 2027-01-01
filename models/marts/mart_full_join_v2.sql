{{ config(materialized='view') }}

WITH annotation AS (
    -- One row per valid gene, with placeholder values already cleaned.
    SELECT
        gene_id,
        gene_name,
        gene_description,
        tf_family,
        gene_biotype,
        kog_description,
        kog_id
    FROM {{ ref('stg_annotation_core') }}
),

foldchange AS (
    -- This is the base: keep fold-change results for every valid gene.
    SELECT *
    FROM {{ ref('stg_foldchange') }}
    WHERE gene_id IS NOT NULL
      AND NULLIF(BTRIM(gene_id::text), '') IS NOT NULL
      AND BTRIM(gene_id::text) <> '.'
),

expression AS (
    SELECT
        gene_id,
        gene_name,
        condition,
        expression_value
    FROM {{ ref('stg_expression') }}
),

mutant_a_down AS (
    SELECT DISTINCT gene_id
    FROM {{ ref('stg_mutant_a_downregulated') }}
    WHERE gene_id IS NOT NULL
      AND NULLIF(BTRIM(gene_id::text), '') IS NOT NULL
      AND BTRIM(gene_id::text) <> '.'
),

mutant_a_up AS (
    SELECT DISTINCT gene_id
    FROM {{ ref('stg_mutant_a_upregulated') }}
    WHERE gene_id IS NOT NULL
      AND NULLIF(BTRIM(gene_id::text), '') IS NOT NULL
      AND BTRIM(gene_id::text) <> '.'
),

wt_down AS (
    SELECT DISTINCT gene_id
    FROM {{ ref('stg_wt_downregulated') }}
    WHERE gene_id IS NOT NULL
      AND NULLIF(BTRIM(gene_id::text), '') IS NOT NULL
      AND BTRIM(gene_id::text) <> '.'
),

wt_up AS (
    SELECT DISTINCT gene_id
    FROM {{ ref('stg_wt_upregulated') }}
    WHERE gene_id IS NOT NULL
      AND NULLIF(BTRIM(gene_id::text), '') IS NOT NULL
      AND BTRIM(gene_id::text) <> '.'
)

SELECT
    f.gene_id,

    COALESCE(a.gene_name, e.gene_name) AS gene_name,
    a.gene_description,
    a.tf_family,
    a.gene_biotype,
    a.kog_description,
    a.kog_id,

    -- Expression has multiple conditions per gene.
    e.condition,
    e.expression_value,

    -- Fold-change and adjusted p-value results for WT and mutant_a.
    f.fc_wt_stress_vs_control,
    f.padj_wt_stress_vs_control,
    f.fc_mutant_a_stress_vs_control,
    f.padj_mutant_a_stress_vs_control,

    -- Flags from the processed up/down gene lists.
    CASE WHEN mutant_a_down.gene_id IS NOT NULL THEN TRUE ELSE FALSE END
        AS mutant_a_downregulated,
    CASE WHEN mutant_a_up.gene_id IS NOT NULL THEN TRUE ELSE FALSE END
        AS mutant_a_upregulated,
    CASE WHEN wt_down.gene_id IS NOT NULL THEN TRUE ELSE FALSE END
        AS wt_downregulated,
    CASE WHEN wt_up.gene_id IS NOT NULL THEN TRUE ELSE FALSE END
        AS wt_upregulated

FROM foldchange AS f

LEFT JOIN annotation AS a
    ON f.gene_id = a.gene_id

LEFT JOIN expression AS e
    ON f.gene_id = e.gene_id

LEFT JOIN mutant_a_down
    ON f.gene_id = mutant_a_down.gene_id

LEFT JOIN mutant_a_up
    ON f.gene_id = mutant_a_up.gene_id

LEFT JOIN wt_down
    ON f.gene_id = wt_down.gene_id

LEFT JOIN wt_up
    ON f.gene_id = wt_up.gene_id
