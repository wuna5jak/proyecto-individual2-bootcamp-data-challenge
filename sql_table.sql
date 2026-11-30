USE google_trends_es_24h;

WITH t AS (
  SELECT
    trend,
    search_volume,
    STR_TO_DATE(REPLACE(started, ' UTC+1', ''), '%M %e, %Y at %h:%i:%s %p') AS inicio,
    STR_TO_DATE(REPLACE(ended,   ' UTC+1', ''), '%M %e, %Y at %h:%i:%s %p') AS fin,
    -- '500K+' -> 500000, so it sorts correctly
    CAST(REGEXP_REPLACE(search_volume, '[^0-9]', '') AS UNSIGNED)
      * CASE WHEN search_volume LIKE '%M+' THEN 1000000
             WHEN search_volume LIKE '%K+' THEN 1000
             ELSE 1 END AS volumen_num,
    -- related searches without the first one (it's the trend itself)
    TRIM(SUBSTRING(breakdown, LENGTH(SUBSTRING_INDEX(breakdown, ',', 1)) + 2)) AS relacionadas,
    LENGTH(breakdown) - LENGTH(REPLACE(breakdown, ',', '')) AS n_rel
  FROM trends
)
SELECT
  trend                              AS Tendencia,
  search_volume                      AS Volumen,
  DATE_FORMAT(inicio, '%d/%m %H:%i') AS Inicio,
  CASE
    WHEN fin IS NULL THEN 'Activa'
    WHEN TIMESTAMPDIFF(MINUTE, inicio, fin) < 60
      THEN CONCAT('Duró ', TIMESTAMPDIFF(MINUTE, inicio, fin), ' min')
    ELSE CONCAT('Duró ', TIMESTAMPDIFF(HOUR, inicio, fin), ' h')
  END                                AS Estado,
  CASE
    WHEN n_rel IS NULL OR n_rel = 0 THEN '—'
    WHEN n_rel <= 3 THEN REPLACE(relacionadas, ',', ', ')
    ELSE CONCAT(REPLACE(SUBSTRING_INDEX(relacionadas, ',', 3), ',', ', '),
                ' + ', n_rel - 3, ' más')
  END                                AS `Búsquedas relacionadas`
FROM t
ORDER BY volumen_num DESC, inicio
LIMIT 20;