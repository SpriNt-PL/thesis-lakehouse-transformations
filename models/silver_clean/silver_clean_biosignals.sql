-- later it should be changed from external into incremental
{{ config(
    materialized='external',  
    location='s3://silver-clean/biosignals/data.parquet'
)
}}

WITH raw_data AS (
    SELECT * FROM read_json_auto('s3://biosignals-bucket/topics/biosignal-data/partition=0/*.json')
),

valid_participations AS (
    SELECT participation_id FROM {{ ref('silver_clean_participation') }}
)

SELECT DISTINCT
    CAST(r.participation_id AS VARCHAR) AS participation_id,
    epoch_ms(CAST(r.ts AS BIGINT)) AS timestamp,
    CAST(r.gsr AS FLOAT) AS gsr,
    CAST(r.ppg AS FLOAT) AS ppg,
    CAST(r.hr AS FLOAT) AS hr
FROM raw_data r
INNER JOIN valid_participations vp
    ON CAST(r.participation_id AS VARCHAR) = vp.participation_id

WHERE r.ts IS NOT NULL
  AND r.participation_id IS NOT NULL
  AND r.gsr IS NOT NULL AND r.gsr >= 0
  AND r.ppg IS NOT NULL AND r.ppg >= 0
  AND r.hr IS NOT NULL AND r.hr BETWEEN 0 AND 250