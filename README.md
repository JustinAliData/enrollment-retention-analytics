# enrollment-retention-analytics

End-to-end business analyst project analyzing 5-year community college enrollment and retention trends using SQL, Python (pandas/seaborn), and Excel. Includes equity gap analysis, HSI grant readiness metrics, a Jupyter notebook with visualizations, and formal BA documentation (BRD, data dictionary, executive summary).

> ⚠️ All data is **synthetic** — generated for portfolio demonstration purposes only.

---

## Project Structure

```
enrollment-retention-analytics/
├── data/
│   ├── raw/
│   │   └── enrollment_data.csv     # 31,461 synthetic enrollment records
│   └── enrollment.db               # SQLite database (normalized schema)
├── sql/
│   ├── 01_schema.sql               # Table definitions + lookup data
│   ├── 02_enrollment_trends.sql    # Semester & campus headcount trends
│   ├── 03_retention_analysis.sql   # Retention by ethnicity, campus, program
│   └── 04_grant_readiness.sql      # HSI eligibility, Pell %, YOY growth (LAG)
├── notebooks/
│   └── enrollment_analysis.ipynb   # Python analysis with pre-rendered charts
├── excel/
│   └── Enrollment_Dashboard.xlsx   # 4-tab Excel dashboard with charts
├── reports/
│   ├── BRD.md                      # Business Requirements Document
│   ├── Data_Dictionary.md          # Field definitions for all tables
│   └── Executive_Summary.md        # Findings & recommendations for stakeholders
└── .gitignore
```

---

## Key Findings

| Metric | Value |
|---|---|
| Dataset size | 31,461 enrollment records |
| Semesters covered | Fall 2019 – Spring 2024 (14 semesters) |
| Post-COVID enrollment growth | +31% (2020 trough → Fall 2023) |
| System-wide retention rate | 61.4% |
| Retention equity gap | 4.2 pp (Asian 63.4% vs. Black/AA 59.2%) |
| Pell-eligible students | 52.1% |
| Campuses qualifying as HSI | **5 of 5** (all exceed 25% Hispanic threshold) |

---

## Tech Stack

| Tool | Purpose |
|---|---|
| SQLite + SQL | Normalized schema, aggregation, window functions (`LAG`) |
| Python / pandas | Data loading, transformation, validation |
| matplotlib / seaborn | Visualization |
| Jupyter Notebook | Reproducible analysis with embedded charts |
| xlsxwriter | Automated Excel dashboard generation |

---

## How to Run

**Prerequisites:** Python 3.10+, pip

```bash
pip install pandas matplotlib seaborn xlsxwriter jupyter

# Explore the notebook
jupyter notebook notebooks/enrollment_analysis.ipynb

# Run SQL queries against the database
sqlite3 data/enrollment.db < sql/02_enrollment_trends.sql
```

The notebook renders fully on GitHub (charts are pre-embedded as base64 images).

---

## Business Context

This project simulates the analytics workflow for a **higher education Business Analyst** supporting an Office of Grants and Academic Compliance (OGAC). The analysis is structured around two real grant programs:

- **Title V HSI Grants** — for institutions where ≥25% of students are Hispanic
- **Title III Part A** — for institutions serving high proportions of Pell-eligible students

See `reports/Executive_Summary.md` for stakeholder-ready findings and recommendations.

---

*Built by Justin Ali · BA Portfolio · July 2026*
