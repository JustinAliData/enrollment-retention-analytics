-- =============================================================
-- 01_schema.sql  |  Higher-Ed Enrollment Analytics
-- Creates normalized tables and loads lookup data
-- =============================================================

CREATE TABLE IF NOT EXISTS campuses (
    campus_id   INTEGER PRIMARY KEY,
    campus_name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS programs (
    program_id   INTEGER PRIMARY KEY,
    program_name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS semesters (
    semester_id   INTEGER PRIMARY KEY,
    semester_name TEXT NOT NULL,
    year          INTEGER NOT NULL,
    term          TEXT NOT NULL   -- Fall / Spring / Summer
);

CREATE TABLE IF NOT EXISTS enrollment (
    enrollment_id INTEGER PRIMARY KEY,
    semester_id   INTEGER NOT NULL REFERENCES semesters(semester_id),
    campus_id     INTEGER NOT NULL REFERENCES campuses(campus_id),
    program_id    INTEGER NOT NULL REFERENCES programs(program_id),
    ethnicity     TEXT    NOT NULL,
    age           INTEGER NOT NULL,
    retained      INTEGER NOT NULL CHECK (retained IN (0,1)),
    gpa           REAL    NOT NULL,
    pell_eligible INTEGER NOT NULL CHECK (pell_eligible IN (0,1))
);

-- Indexes for common query patterns
CREATE INDEX IF NOT EXISTS idx_enr_semester  ON enrollment(semester_id);
CREATE INDEX IF NOT EXISTS idx_enr_campus    ON enrollment(campus_id);
CREATE INDEX IF NOT EXISTS idx_enr_program   ON enrollment(program_id);
CREATE INDEX IF NOT EXISTS idx_enr_ethnicity ON enrollment(ethnicity);

-- ── Lookup data ───────────────────────────────────────────────
INSERT OR IGNORE INTO campuses VALUES
    (1,'LSC-CyFair'),
    (2,'LSC-Kingwood'),
    (3,'LSC-Montgomery'),
    (4,'LSC-North Harris'),
    (5,'LSC-Tomball');

INSERT OR IGNORE INTO programs VALUES
    (1,'Business Administration'),
    (2,'Computer Science'),
    (3,'Nursing'),
    (4,'Liberal Arts'),
    (5,'Engineering'),
    (6,'Education'),
    (7,'Health Sciences'),
    (8,'Criminal Justice'),
    (9,'Welding Technology'),
    (10,'Cosmetology');

INSERT OR IGNORE INTO semesters VALUES
    (1, 'Fall 2019',   2019,'Fall'),
    (2, 'Spring 2020', 2020,'Spring'),
    (3, 'Summer 2020', 2020,'Summer'),
    (4, 'Fall 2020',   2020,'Fall'),
    (5, 'Spring 2021', 2021,'Spring'),
    (6, 'Summer 2021', 2021,'Summer'),
    (7, 'Fall 2021',   2021,'Fall'),
    (8, 'Spring 2022', 2022,'Spring'),
    (9, 'Summer 2022', 2022,'Summer'),
    (10,'Fall 2022',   2022,'Fall'),
    (11,'Spring 2023', 2023,'Spring'),
    (12,'Summer 2023', 2023,'Summer'),
    (13,'Fall 2023',   2023,'Fall'),
    (14,'Spring 2024', 2024,'Spring');
