-- Table journalière des données météorologiques
{{ config(materialized='view')}}

SELECT
    city,
    DATE_TRUNC('day', timestamp) AS day,
    AVG(temperature) AS avg_temperature,
    MIN(temperature) AS min_temperature,
    MAX(temperature) AS max_temperature,
    AVG(humidity) AS avg_humidity,
    AVG(pressure) AS avg_pressure,
    AVG(wind_speed) AS avg_wind_speed
FROM {{ ref('stg_weather') }}
GROUP BY 1, 2