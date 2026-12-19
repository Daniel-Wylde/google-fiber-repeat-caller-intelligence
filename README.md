# Google Fiber Repeat Caller Intelligence

A business intelligence project examining repeat customer-service contacts across three Google Fiber markets, built as part of the Google Business Intelligence Professional Certificate.

**Live dashboard:** [Google Fiber Repeat Callers Dashboard on Tableau Public](https://public.tableau.com/app/profile/daniel.wylde7800/viz/GoogleFiberRepeatCallersDashboard/GoogleFiberRepeatCallersDashboard)

---

## 📌 Project Overview

Google Fiber stakeholders needed to understand how often customers contact support again within seven days of an initial inquiry, which markets generate the most repeat contacts, and which problem types drive them. The project follows the business intelligence workflow from requirements gathering and data modelling in BigQuery through to an interactive Tableau dashboard with an executive summary.

The combined target table contains **1,350 rows**: 450 rows for each of `market_1`, `market_2` and `market_3`, covering five problem types (`type_1` to `type_5`). For each initial contact date, `contacts_n` records initial contacts and `contacts_n_1` to `contacts_n_7` record repeat contacts on each of the following seven days.

---

## 📁 Repository Contents

- **[data/google_fiber_target.csv](data/google_fiber_target.csv):** Combined target table exported from BigQuery, 1,350 rows and 11 fields.
- **[sql/target_table.sql](sql/target_table.sql):** BigQuery SQL used to stack the three market tables into one target table with `UNION ALL`.
- **[sql/validation_queries.sql](sql/validation_queries.sql):** Validation queries for row counts, market totals, repeat-caller rates and problem-type totals.
- **[docs/Project_Requirements_Document.docx](docs/Project_Requirements_Document.docx):** Project requirements, scope and success criteria.
- **[docs/Stakeholder_Requirements_Document.docx](docs/Stakeholder_Requirements_Document.docx):** Stakeholder requirements and dashboard needs.
- **[docs/Strategy_Document.docx](docs/Strategy_Document.docx):** Dashboard strategy, planned visualisations and accessibility requirements.

---

## 🔍 Key Business Questions

1. Which markets have the most repeat callers?
2. Which markets have the highest repeat-caller rate per initial contact?
3. Which problem types drive repeat contacts?

## 📊 Key Insights

- **Highest total:** `market_1` generated **12,647** repeat callers, more than the other two markets combined.
- **Highest rate:** `market_3` had the highest repeat-caller rate at **0.4473** repeat callers per initial contact, about **44.7%**, despite a lower total of 6,806.
- **Lowest on both measures:** `market_2` had only **787** repeat callers and the lowest rate, **0.1793**.
- **Biggest problem types:** `type_5` was the largest driver overall with **10,253** repeat callers, followed by `type_2` with **5,987**. Together they account for most repeat contact volume.
- **Total versus rate matters:** Ranking by total alone points resources at `market_1`, but the rate shows `market_3` has the deeper first-contact resolution problem relative to its initial contact volume.

| Market | Initial contacts | Repeat callers | Repeat callers per initial contact |
| --- | ---: | ---: | ---: |
| market_1 | 45,333 | 12,647 | 0.2790 |
| market_2 | 4,389 | 787 | 0.1793 |
| market_3 | 15,217 | 6,806 | 0.4473 |

---

## 🛠️ Method

1. **Requirements:** Defined the business problem, stakeholders, scope, success criteria and accessibility requirements in the project, stakeholder and strategy documents.
2. **Data modelling:** Loaded the three market datasets into BigQuery and combined them into a single `google_fiber_target` table using `UNION ALL`, then exported the target table as CSV for Tableau.
3. **Data cleaning:** The source contact fields contain the text value `null`, so Tableau calculated fields convert null, blank and text `null` values to 0 before summing.
4. **Calculated fields:**
   - Total Repeat Callers = repeat contacts on days 1 to 7, excluding the initial contact day.
   - Average Repeat Callers = total repeat callers divided by initial contacts, calculated as an aggregate ratio rather than an average of row-level ratios.
5. **Dashboard:** Built three interactive views in Tableau: total repeat callers by market filtered by problem type, average repeat callers by market filtered by problem type, and repeat callers by problem type filtered by market. Clear titles, axis labels, data labels and visible filters support accessibility, and an executive summary panel records the business questions, insights and monitoring approach.
6. **Validation:** Dashboard totals were reconciled back to BigQuery and to the exported CSV: 450 rows per market, 1,350 rows in total, and market totals of 12,647, 787 and 6,806 repeat callers.

## 🔁 Monitoring

Refresh the target table regularly and use the market and problem-type filters to monitor repeat callers over time, track whether first-contact resolution improves, and check whether interventions in `market_3` and on `type_5` and `type_2` problems reduce repeat contact rates.

---

**Author:** Daniel Wylde

**Credential:** Google Business Intelligence Professional Certificate
