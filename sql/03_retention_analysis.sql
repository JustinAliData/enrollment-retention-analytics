-- =============================================================
-- 03_retention_analysis.sql
-- Retention rates by ethnicity, campus, and program
-- =============================================================

-- Retention rate by ethnicity (system-wide)
SELECT
    ethnicity,
    COUNT(*)                                    AS enrolled,
    SUM(retained)                               AS retained_n,
    ROUND(100.0 * SUM(retained) / COUNT(*), 1) AS retention_rate_pct
FROM enrollment
GROUP BY ethnicity
ORDER BY retention_rate_pct DESC;


-- Equity gap: difference between highest and lowest retention group
WITH by_eth AS (
    SELECT
        ethnicity,
        ROUND(100.0 * SUM(retained) / COUNT(*), 1) AS rate
    FROM enrollment
    GROUP BY ethnicity
)
SELECT
    MAX(rate) AS highest_rate,
    MIN(rate) AS lowest_rate,
    MAX(rate) - MIN(rate) AS equity_gap_pp
FROM by_eth;


-- Retention by campus
SELECT
    c.campus_name,
    COUNT(*)                                    AS enrolled,
    ROUND(100.0 * SUM(e.retained) / COUNT(*), 1) AS retention_rate_pct
FROM enrollment e
JOIN campuses c ON e.campus_id = c.campus_id
GROUP BY c.campus_id
ORDER BY retention_rate_pct DESC;


-- Retention by program (top 5 and bottom 5)
SELECT
    p.program_name,
    COUNT(*)                                    AS enrolled,
    ROUND(100.0 * SUM(e.retained) / COUNT(*), 1) AS retention_rate_pct
FROM enrollment e
JOIN programs p ON e.program_id = p.program_id
GROUP BY p.program_id
ORDER BY retention_rate_pct DESC;


-- GPA distribution by retained vs. not retained
SELECT
    retained,
    ROUND(AVG(gpa), 2)  AS avg_gpa,
    ROUND(MIN(gpa), 2)  AS min_gpa,
    ROUND(MAX(gpa), 2)  AS max_gpa
FROM enrollment
GROUP BY retained;
