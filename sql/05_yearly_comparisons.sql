SELECT 
    year,
    COUNT(*) AS events,
    SUM(laid_off_count) AS total_laid_off,
    SUM(CASE WHEN is_mega_layoff THEN 1 ELSE 0 END) AS mega_layoffs
FROM stg_layoffs
GROUP BY year
ORDER BY year;

---comparisons over the years