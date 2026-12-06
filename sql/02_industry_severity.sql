WITH industry_stats AS (
    SELECT 
        industry,
        COUNT(*) AS events,
        SUM(laid_off_count) AS total_laid_off,
        ROUND(AVG(laid_off_count), 0) AS avg_per_event
    FROM stg_layoffs
    GROUP BY industry
)
SELECT 
    industry,
    events,
    total_laid_off,
    avg_per_event,
    RANK() OVER (ORDER BY total_laid_off DESC) AS volume_rank,
    RANK() OVER (ORDER BY avg_per_event DESC) AS severity_rank
FROM industry_stats
ORDER BY volume_rank ASC;

----which sectore were affected most