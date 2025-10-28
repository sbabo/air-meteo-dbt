-- Table journalière des polluants atmosphériques
{{ config(materialized='view')}}

SELECT
    locationId,
    day,
    AVG(value) AS avg_value,
    MIN(value) AS min_value,
    MAX(value) AS max_value
FROM {{ ref('stg_pollution') }}
GROUP BY 1, 2