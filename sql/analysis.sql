-- Total crimes by year
SELECT
    YEAR,
    SUM(MURDER + RAPE + THEFT + ROBBERY + RIOTS) AS total_crimes
FROM crime_data
GROUP BY YEAR
ORDER BY YEAR;

-- Top 10 crime-prone states
SELECT
    STATE_UT,
    SUM(MURDER + RAPE + THEFT + ROBBERY) AS total_crimes
FROM crime_data
GROUP BY STATE_UT
ORDER BY total_crimes DESC
LIMIT 10;

-- Crime type distribution
SELECT 'MURDER' AS crime_type, SUM(MURDER) FROM crime_data
UNION ALL
SELECT 'RAPE', SUM(RAPE) FROM crime_data
UNION ALL
SELECT 'THEFT', SUM(THEFT) FROM crime_data
UNION ALL
SELECT 'ROBBERY', SUM(ROBBERY) FROM crime_data
ORDER BY 2 DESC;

-- Year-over-year theft trend
SELECT
    YEAR,
    SUM(THEFT) AS total_theft,
    SUM(THEFT) - LAG(SUM(THEFT)) OVER (ORDER BY YEAR) AS yoy_change
FROM crime_data
GROUP BY YEAR;
