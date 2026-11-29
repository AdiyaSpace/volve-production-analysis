# Volve Field Production Data Analysis

Exploratory and production data analysis of the **Volve oil field** (North Sea) using SQL to evaluate well performance, production dynamics, and operational efficiency.

## Tech Stack & Data Source
* **Database:** SQLite (managed via DBeaver)
* **Language:** SQL
* **Dataset:** Equinor Volve Field Open Dataset (`Daily Production Data`)

## Project Structure & Progress
* `scripts/01_exploratory_analysis.sql` — Initial data exploration, timeframe validation, and wellbore classification.
* *(Upcoming)* `scripts/02_production_performance.sql` — Cumulative oil, gas, and water production analysis by well.

## Key Findings (In Progress)
* **Dataset Scale:** 15,634 daily operational records across **7 unique wellbores**.
* **Wellbore Lifecycle Insights:** Querying distinct combinations of wellbore attributes returned 10 records for 7 wells, indicating that certain wells transitioned between operational modes (e.g., from production to water injection) during the field's lifecycle.
* **Data Quality Note:** Dates are stored in a non-ISO string format (`DATEPRD`), requiring string parsing before accurate chronological aggregation.
