-- 1. Dataset overview: total record count, unique wellbores, and production timeframe
SELECT 
    COUNT(*) AS total_rows,
    COUNT(DISTINCT WELL_BORE_CODE) AS unique_wells,
    MIN(DATEPRD) AS start_date,
    MAX(DATEPRD) AS end_date
FROM daily_production;

-- 2. Wellbore inventory: list of all wells, flow types (production vs. injection), and well classifications
SELECT DISTINCT 
    WELL_BORE_CODE,
    NPD_WELL_BORE_NAME,
    FLOW_KIND,
    WELL_TYPE
FROM daily_production
ORDER BY WELL_BORE_CODE

-- 3. Identify wells that changed operational status (FLOW_KIND or WELL_TYPE) over their lifecycle
SELECT 
    WELL_BORE_CODE,
    NPD_WELL_BORE_NAME,
    COUNT(*) AS status_combinations
FROM (
    SELECT DISTINCT WELL_BORE_CODE, NPD_WELL_BORE_NAME, FLOW_KIND, WELL_TYPE
    FROM daily_production
)
GROUP BY WELL_BORE_CODE, NPD_WELL_BORE_NAME
HAVING COUNT(*) > 1;
