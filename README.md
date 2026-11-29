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
* **Production & Injection Performance:** Top oil producer is `[Well Name]` (`[Oil Volume]` Sm³), while `[Well Name]` recorded the highest water cut (`[Water Cut]%`). Water injection was carried out by `[Number]` wells, led by `[Well Name]`.
