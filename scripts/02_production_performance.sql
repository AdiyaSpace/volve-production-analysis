-- Cumulative production performance and water cut analysis across producing wells
WITH well_totals AS (
    SELECT
        WELL_BORE_CODE,
        NPD_WELL_BORE_NAME,
        ROUND(SUM(CAST(REPLACE(BORE_OIL_VOL, CHAR(160), '') AS REAL)), 2) AS clean_oil,
        ROUND(SUM(CAST(REPLACE(BORE_GAS_VOL, CHAR(160), '') AS REAL)), 2) AS clean_gas,
        SUM(BORE_WAT_VOL) AS BORE_WAT_VOL
    FROM daily_production
    WHERE FLOW_KIND = 'production'
    GROUP BY WELL_BORE_CODE, NPD_WELL_BORE_NAME
)
SELECT 
    *,
    ROUND(100.0 * (BORE_WAT_VOL / (NULLIF(clean_oil + BORE_WAT_VOL, 0))), 2) AS water_cut
FROM well_totals
ORDER BY clean_oil DESC;

-- Cumulative water injection volume by injection well
SELECT
    WELL_BORE_CODE,
    NPD_WELL_BORE_NAME,
    ROUND(SUM(CAST(REPLACE(BORE_WI_VOL, CHAR(160), '') AS REAL)), 2) AS clean_water
FROM daily_production
WHERE FLOW_KIND = 'injection'
GROUP BY WELL_BORE_CODE, NPD_WELL_BORE_NAME
ORDER BY clean_water DESC;
