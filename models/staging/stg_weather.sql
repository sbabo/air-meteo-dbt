-- Modèle staging pour les données météorologiques
{{ config(materialized='view')}}

SELECT
    id,
    city,
    timestamp,
    temperature,
    humidity,
    pressure,
    wind_speed,
    weather
FROM {{ source('air_meteo', 'weather') }}