-- Annual production trends and wellbore-level water cut progression (2008–2016)
WITH well_totals AS (
    SELECT
        '20' || SUBSTR(DATEPRD, -2) AS year,   
        WELL_BORE_CODE,	
        NPD_WELL_BORE_NAME,
        ROUND(SUM(CAST(REPLACE(BORE_OIL_VOL, CHAR(160), '') AS REAL)), 2) AS clean_oil,
        ROUND(SUM(CAST(REPLACE(BORE_GAS_VOL, CHAR(160), '') AS REAL)), 2) AS clean_gas,
        SUM(BORE_WAT_VOL) AS BORE_WAT_VOL
    FROM daily_production
    WHERE FLOW_KIND = 'production'
    GROUP BY year, WELL_BORE_CODE, NPD_WELL_BORE_NAME
)
SELECT 
    *,
    ROUND(100.0 * (BORE_WAT_VOL / (NULLIF(clean_oil + BORE_WAT_VOL, 0))), 2) AS water_cut
FROM well_totals
ORDER BY year ASC, water_cut DESC;
