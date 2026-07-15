# Data Dictionary

**Project:** Enrollment & Retention Analytics  
**Database:** `data/enrollment.db` (SQLite)  
**Last Updated:** July 2026

---

## Table: `enrollment` (fact table)

| Column | Type | Description | Values / Range |
|---|---|---|---|
| `enrollment_id` | INTEGER | Unique record identifier (PK) | 1 – 31,461 |
| `semester_id` | INTEGER | FK → semesters | 1–14 |
| `campus_id` | INTEGER | FK → campuses | 1–5 |
| `program_id` | INTEGER | FK → programs | 1–10 |
| `ethnicity` | TEXT | Student self-reported ethnicity | Hispanic, White, Black/AA, Asian, Other |
| `age` | INTEGER | Student age at enrollment | 18–50 |
| `retained` | INTEGER | Returned following semester (1=yes, 0=no) | 0, 1 |
| `gpa` | REAL | Semester GPA | 0.00–4.00 |
| `pell_eligible` | INTEGER | Pell Grant eligible (1=yes, 0=no) | 0, 1 |

---

## Table: `campuses` (dimension)

| Column | Type | Description |
|---|---|---|
| `campus_id` | INTEGER | Primary key |
| `campus_name` | TEXT | Full campus name (e.g., `LSC-CyFair`) |

**Values:** LSC-CyFair, LSC-Kingwood, LSC-Montgomery, LSC-North Harris, LSC-Tomball

---

## Table: `programs` (dimension)

| Column | Type | Description |
|---|---|---|
| `program_id` | INTEGER | Primary key |
| `program_name` | TEXT | Academic program name |

**Values:** Business Administration, Computer Science, Nursing, Liberal Arts, Engineering, Education, Health Sciences, Criminal Justice, Welding Technology, Cosmetology

---

## Table: `semesters` (dimension)

| Column | Type | Description | Example |
|---|---|---|---|
| `semester_id` | INTEGER | Primary key | 1 |
| `semester_name` | TEXT | Human-readable label | `Fall 2019` |
| `year` | INTEGER | Calendar year | 2019 |
| `term` | TEXT | Academic term | Fall / Spring / Summer |

**Range:** Fall 2019 – Spring 2024 (14 semesters)

---

## Derived Metrics (computed in queries / notebook)

| Metric | Definition |
|---|---|
| **Retention rate** | `SUM(retained) / COUNT(*) * 100` per group |
| **Equity gap** | `MAX(retention_rate) – MIN(retention_rate)` across ethnicity groups |
| **Hispanic %** | `SUM(ethnicity='Hispanic') / COUNT(*) * 100` per campus/semester |
| **HSI eligible** | `hispanic_pct >= 25` per federal Title V definition |
| **Pell concentration** | `SUM(pell_eligible) / COUNT(*) * 100` |
| **YOY growth** | `(current_headcount – prior_headcount) / prior_headcount * 100` via `LAG()` |

---

## Notes

- All data is **synthetic** and generated with `random.seed(42)` for reproducibility.
- Retention is modeled with realistic demographic variation based on national community college benchmarks.
- Pell eligibility is simulated at ~52% system-wide, consistent with Texas community college averages.
