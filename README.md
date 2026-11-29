# Volve Field Production Data Analysis

Exploratory and production data analysis of the **Volve oil field** (North Sea) using SQL to evaluate well performance, production dynamics, and operational efficiency.

## Tech Stack & Data Source
* **Database:** SQLite (managed via DBeaver)
* **Language:** SQL
* **Dataset:** Equinor Volve Field Open Dataset (`Daily Production Data`)

## Project Structure & Progress
* `scripts/01_exploratory_analysis.sql` — Initial data exploration, timeframe validation, and wellbore lifecycle classification.
* `scripts/02_production_performance.sql` — Cumulative oil, gas, and water production by well, water cut calculation, and water injection analysis.
* *(Upcoming)* `scripts/03_time_series_dynamics.sql` — Yearly and monthly production trends and field decline curve analysis.

## Key Findings (In Progress)
* **Dataset Scale & Wellbore Lifecycle:** 15,634 daily records across **7 unique wellbores**. Two wells (`15/9-F-1 C` and `15/9-F-5`) transitioned between operational modes (production and water injection) during the field's lifecycle.
* **Data Cleaning:** Resolved string-formatted numeric fields containing non-breaking spaces (`U+00A0` / `CHAR(160)`) prior to aggregation.
* **Production & Injection Performance:** Top oil producers are `15/9-F-12` (4,579,620 Sm³) and `15/9-F-14` (3,942,270 Sm³), together accounting for over 85% of total field oil output with minimal water cut (<5%), whereas `15/9-F-1 C` recorded the highest water cut (`49.5%`).
