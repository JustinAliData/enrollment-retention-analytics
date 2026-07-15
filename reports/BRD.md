# Business Requirements Document (BRD)

**Project:** Enrollment & Retention Analytics Dashboard  
**Institution:** Lone Star College District (Simulated)  
**Prepared by:** Justin Ali, Business Analyst  
**Date:** July 2026  
**Version:** 1.0

---

## 1. Executive Summary

The Office of Grants and Academic Compliance (OGAC) requires a data-driven view of enrollment trends, student retention equity gaps, and federal grant eligibility across LSC's five campuses. This project delivers a reusable analytics pipeline — SQL schema, Python analysis, and Excel dashboard — to support Title V HSI grant applications and institutional equity reporting.

---

## 2. Business Problem

OGAC currently tracks enrollment figures in isolated semester reports with no cross-campus or longitudinal comparison. Decision-makers lack:

- A unified view of enrollment trends before and after COVID disruptions
- Quantified retention equity gaps by student demographic
- A repeatable method to assess HSI (Hispanic-Serving Institution) eligibility each semester

Without this, grant writers rely on manually assembled data that is slow to produce and error-prone.

---

## 3. Objectives

1. Quantify Fall enrollment trends from 2019 through 2023
2. Calculate retention rates by ethnicity, campus, and program
3. Identify equity gaps and flag highest-need student populations
4. Assess HSI and Pell eligibility indicators for each campus
5. Deliver findings in formats usable by non-technical stakeholders (Excel) and analysts (SQL + Python)

---

## 4. Scope

**In Scope**
- Enrollment data: Fall 2019 through Spring 2024 (14 semesters)
- All five LSC campuses: CyFair, Kingwood, Montgomery, North Harris, Tomball
- Ten academic programs
- Student attributes: ethnicity, age, GPA, retention status, Pell eligibility

**Out of Scope**
- Financial aid disbursement amounts
- Course-level grade data
- Transfer and graduation outcomes

---

## 5. Stakeholders

| Role | Name / Group | Interest |
|---|---|---|
| Primary Sponsor | OGAC Director | Grant readiness, compliance reporting |
| Data Consumer | Institutional Research | Accuracy of underlying data |
| End User | Grant Writers | Pell %, HSI eligibility tables |
| Technical Lead | Business Analyst (Justin Ali) | Pipeline design and delivery |

---

## 6. Functional Requirements

| ID | Requirement |
|---|---|
| FR-01 | System shall store enrollment records in a normalized relational schema |
| FR-02 | System shall calculate semester-over-semester headcount by campus |
| FR-03 | System shall calculate retention rate by ethnicity with equity gap metric |
| FR-04 | System shall flag campuses meeting the federal HSI threshold (≥25% Hispanic) |
| FR-05 | System shall calculate Pell-eligible % by campus |
| FR-06 | System shall provide YOY enrollment growth using window functions |
| FR-07 | Excel dashboard shall include charts for non-technical stakeholders |

---

## 7. Non-Functional Requirements

- SQL queries must run in under 5 seconds on a 100,000-row dataset
- All outputs must be reproducible from the raw CSV using the provided scripts
- Excel dashboard must not require macros or external connections

---

## 8. Assumptions & Constraints

- Data is synthetic and generated for demonstration purposes
- SQLite is used as a lightweight, portable database engine
- Python 3.10+ and standard data science libraries (pandas, matplotlib, seaborn) required

---

## 9. Acceptance Criteria

- [ ] All SQL queries return results consistent with raw CSV counts
- [ ] Notebook renders completely on GitHub without kernel execution
- [ ] Excel dashboard charts reflect the same values as SQL output
- [ ] HSI eligibility determination matches federal definition (≥25% Hispanic headcount)
