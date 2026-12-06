SELECT 
    year_month,
    COUNT(*) AS layoff_events,
    SUM(laid_off_count) AS total_people_laid_off
FROM stg_layoffs
GROUP BY year_month
ORDER BY year_month ASC;

---check the trend over time