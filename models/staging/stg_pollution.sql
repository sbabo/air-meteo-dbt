-- Modèle staging pour les données de pollution de l'air
{{ config(materialized='view')}}

SELECT
    id,
    locationId,
    sensorsId,
    latitude,
    longitude,
    value,
    unit,
    datetime_utc::date AS day,
    datetime_local
FROM {{ source('air_meteo', 'pollution') }}