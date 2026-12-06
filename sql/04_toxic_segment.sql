WITH segment_stats AS (
    SELECT 
        industry,
        funding_stage,
        COUNT(*) AS events,
        SUM(laid_off_count) AS total_laid_off,
        ROUND(AVG(laid_off_count), 0) AS avg_laid_off
    FROM stg_layoffs
    WHERE funding_stage != 'Unknown' 
      AND industry != 'Other'
    GROUP BY industry, funding_stage
    HAVING COUNT(*) >= 3 -- Only look at segments with at least 3 events (statistical significance)
)
SELECT 
    industry,
    funding_stage,
    events,
    total_laid_off,
    avg_laid_off
FROM segment_stats
ORDER BY avg_laid_off DESC
LIMIT 10;

----which sector and funding stage are in dangerous right now