-- =============================================================
-- 04_grant_readiness.sql
-- Federal grant eligibility indicators
-- HSI (Hispanic-Serving Institution): Hispanic >= 25% of headcount
-- Pell concentration, YOY growth via LAG()
-- =============================================================

-- HSI eligibility check per campus (most recent Fall)
WITH latest_fall AS (
    SELECT MAX(semester_id) AS sid
    FROM semesters
    WHERE term = 'Fall'
),
campus_eth AS (
    SELECT
        c.campus_name,
        COUNT(*)                                               AS total,
        SUM(CASE WHEN e.ethnicity = 'Hispanic' THEN 1 ELSE 0 END) AS hispanic_n,
        ROUND(100.0 * SUM(CASE WHEN e.ethnicity = 'Hispanic' THEN 1 ELSE 0 END)
              / COUNT(*), 1)                                   AS hispanic_pct
    FROM enrollment e
    JOIN campuses  c ON e.campus_id   = c.campus_id
    JOIN latest_fall lf ON e.semester_id = lf.sid
    GROUP BY c.campus_id
)
SELECT
    campus_name,
    total,
    hispanic_n,
    hispanic_pct,
    CASE WHEN hispanic_pct >= 25 THEN 'ELIGIBLE' ELSE 'NOT ELIGIBLE' END AS hsi_status
FROM campus_eth
ORDER BY hispanic_pct DESC;


-- Pell concentration by campus
SELECT
    c.campus_name,
    COUNT(*)                                               AS enrolled,
    SUM(e.pell_eligible)                                  AS pell_n,
    ROUND(100.0 * SUM(e.pell_eligible) / COUNT(*), 1)    AS pell_pct
FROM enrollment e
JOIN campuses c ON e.campus_id = c.campus_id
GROUP BY c.campus_id
ORDER BY pell_pct DESC;


-- Year-over-year Fall enrollment growth using LAG window function
WITH fall_counts AS (
    SELECT
        s.year,
        COUNT(*) AS headcount
    FROM enrollment e
    JOIN semesters s ON e.semester_id = s.semester_id
    WHERE s.term = 'Fall'
    GROUP BY s.year
)
SELECT
    year,
    headcount,
    LAG(headcount) OVER (ORDER BY year)  AS prior_year,
    headcount - LAG(headcount) OVER (ORDER BY year) AS yoy_change,
    ROUND(100.0 * (headcount - LAG(headcount) OVER (ORDER BY year))
          / LAG(headcount) OVER (ORDER BY year), 1) AS yoy_pct
FROM fall_counts
ORDER BY year;


-- Underserved student summary (Pell + ethnicity underrepresented)
SELECT
    ROUND(100.0 * SUM(pell_eligible)   / COUNT(*), 1) AS pct_pell_eligible,
    ROUND(100.0 * SUM(CASE WHEN ethnicity IN ('Hispanic','Black/AA') THEN 1 ELSE 0 END)
          / COUNT(*), 1)                               AS pct_underrepresented,
    ROUND(AVG(gpa), 2)                                AS system_avg_gpa
FROM enrollment;
