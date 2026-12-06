SELECT 
    funding_stage,
    COUNT(*) AS total_events,
    SUM(laid_off_count) AS total_laid_off,
    ROUND(AVG(laid_off_count), 0) AS avg_people_cut
FROM stg_layoffs
WHERE funding_stage != 'Unknown' 
GROUP BY funding_stage
ORDER BY avg_people_cut DESC;

---which funding stage lays off more people