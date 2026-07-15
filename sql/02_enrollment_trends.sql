-- =============================================================
-- 02_enrollment_trends.sql
-- Semester-over-semester enrollment counts by campus
-- =============================================================

-- Total headcount per semester (all campuses)
SELECT
    s.semester_name,
    s.year,
    s.term,
    COUNT(*)                          AS headcount,
    ROUND(AVG(e.gpa), 2)             AS avg_gpa,
    ROUND(100.0 * SUM(e.pell_eligible) / COUNT(*), 1) AS pct_pell
FROM enrollment e
JOIN semesters s ON e.semester_id = s.semester_id
GROUP BY s.semester_id
ORDER BY s.semester_id;


-- Headcount per campus per Fall semester (apples-to-apples YOY)
SELECT
    c.campus_name,
    s.year,
    COUNT(*) AS fall_headcount
FROM enrollment e
JOIN semesters s ON e.semester_id = s.semester_id
JOIN campuses  c ON e.campus_id   = c.campus_id
WHERE s.term = 'Fall'
GROUP BY c.campus_id, s.year
ORDER BY c.campus_name, s.year;


-- Enrollment share by ethnicity per semester
SELECT
    s.semester_name,
    e.ethnicity,
    COUNT(*) AS n,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (PARTITION BY s.semester_id), 1) AS pct
FROM enrollment e
JOIN semesters s ON e.semester_id = s.semester_id
GROUP BY s.semester_id, e.ethnicity
ORDER BY s.semester_id, e.ethnicity;
