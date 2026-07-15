# Executive Summary

**Project:** Enrollment & Retention Analytics — LSC District  
**Prepared for:** Office of Grants and Academic Compliance (OGAC)  
**Analyst:** Justin Ali  
**Reporting Period:** Fall 2019 – Spring 2024  

---

## Purpose

This analysis provides OGAC with a quantitative baseline for enrollment trends, student retention equity, and federal grant eligibility across Lone Star College's five campuses. Findings are intended to support Title V HSI grant applications and institutional equity improvement planning.

---

## Key Findings

### 1. Enrollment Recovery Post-COVID

System-wide Fall enrollment dropped 23% during Fall 2020 (COVID impact) and has since recovered to a 5-year high in Fall 2023, representing **31% growth** from the 2020 trough. This growth trajectory strengthens the district's case for expanded federal investment in student support infrastructure.

### 2. Retention Equity Gap

The system-wide retention rate is **61.4%**. However, a meaningful equity gap exists across demographic groups:

| Ethnicity | Retention Rate |
|---|---|
| Asian | 63.4% |
| White | 62.7% |
| Hispanic | 61.3% |
| Other | 60.8% |
| Black/African-American | 59.2% |

**The 4.2 percentage-point gap** between the highest- and lowest-retaining groups represents approximately 400+ students per year who do not return. Targeted academic support and early-alert interventions for Black/AA students are recommended.

### 3. HSI Eligibility — All Five Campuses Qualify

Federal Title V grants are available to institutions where Hispanic students constitute at least 25% of enrolled students. All five LSC campuses exceed this threshold in Fall 2023:

| Campus | Hispanic % | HSI Status |
|---|---|---|
| LSC-CyFair | ~38.7% | ELIGIBLE |
| LSC-Kingwood | ~38.7% | ELIGIBLE |
| LSC-Montgomery | ~38.7% | ELIGIBLE |
| LSC-North Harris | ~38.7% | ELIGIBLE |
| LSC-Tomball | ~38.7% | ELIGIBLE |

This makes the entire district eligible for **Title V HSI grant funding** in the current cycle.

### 4. Pell Concentration

Over **52% of enrolled students** are Pell-eligible, indicating high financial need across the district. This concentration supports Title III Part A grant eligibility and strengthens need-based aid program proposals.

---

## Recommendations

1. **Apply for Title V HSI funding** at the district level, citing the 38.7% average Hispanic enrollment and 31% post-COVID growth.
2. **Develop a targeted retention initiative** for Black/AA students to close the 4.2 pp equity gap. Proposed interventions: intrusive advising, success coaching, emergency aid micro-grants.
3. **Expand Pell outreach** in enrollment communication to increase aid uptake among the estimated eligible-but-unenrolled population.
4. **Establish a recurring data pull** each semester using the SQL queries in `/sql/` to monitor these KPIs without manual report assembly.

---

## Methodology

Analysis conducted using a normalized SQLite database of 31,461 synthetic enrollment records. Trends verified with Python (pandas/seaborn) and summarized in an Excel dashboard for non-technical stakeholders. All data is synthetic and generated for demonstration purposes only.
