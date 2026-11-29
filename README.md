# Volve Field Production Data Analysis

Exploratory and production data analysis of the **Volve oil field** (North Sea) using SQL to evaluate well performance, reservoir depletion dynamics, and late-life asset monetization strategy.

## Tech Stack & Data Source
* **Database:** SQLite (managed via DBeaver)
* **Language:** SQL
* **Dataset:** Equinor Volve Field Open Dataset (`Daily Production Data`)

## Project Structure
* `scripts/01_exploratory_analysis.sql` — Initial data exploration, timeframe validation, and wellbore lifecycle classification.
* `scripts/02_production_performance.sql` — Cumulative oil, gas, and water production by well, water cut calculation, and water injection analysis.
* `scripts/03_time_series_dynamics.sql` — Annual production trends and wellbore-level water cut progression (2008–2016).

## Business Conclusions & Key Findings

1. **Data Quality & Operational Lifecycle Insights**
   * **Dataset Scale:** Analyzed 15,634 daily operational records across **7 unique wellbores** (2008–2016).
   * **Wellbore Reclassification:** Two wells (`15/9-F-1 C` and `15/9-F-5`) transitioned between operational modes (production and water injection) during the field's lifecycle, demonstrating active reservoir management.
   * **Data Cleaning:** Resolved string-formatted numeric fields containing non-breaking spaces (`U+00A0` / `CHAR(160)`) and non-ISO date strings prior to aggregation.

2. **Asset Concentration & Well Productivity**
   * **Core Revenue Drivers:** Production was heavily concentrated in two flagship wells — `15/9-F-12` (4,579,620 Sm³) and `15/9-F-14` (3,942,270 Sm³) — which together generated **over 85% of total oil output** while maintaining exceptionally low cumulative water cut (<5%).

3. **Portfolio Masking Effect (Aggregated vs. Well-Level Metrics)**
   * **Hidden Early Signals:** Field-wide water cut appeared deceptively stable at ~4% in 2009 and dropped to ~1% during 2010–2012. However, cohort-level breakdown revealed that core producers (`15/9-F-12` at 3.39% and `15/9-F-14` at 5.52%) already experienced an early water breakthrough in 2009, which was temporarily masked in aggregate figures by high-volume oil output and reservoir stabilization.

4. **Late-Life Monetization & Economic Limit Strategy**
   * **Maximizing Recovery:** Post-2013 data reflects a deliberate late-life extraction strategy. Operators used aggressive water injection and infill drilling (`15/9-F-1 C` and `15/9-F-15 D` in 2014) to sweep remaining oil reserves despite inevitable water encroachment.
   * **Decommissioning Trigger:** By 2016, water cut surged to **35.82%** on core well `15/9-F-12` and exceeded **56–76%** on late-stage wells (`15/9-F-15 D` and `15/9-F-1 C`). The field was shut down once water handling costs reached the economic limit relative to remaining oil revenue — successfully maximizing total recovery well beyond initial field life projections.
## Interactive Dashboard (Tableau Public)
Explore the interactive visualization of well productivity and water cut dynamics: **[View Interactive Dashboard on Tableau Public](https://public.tableau.com/authoring/VolveOilProduction/TotalOilProductionWaterCutbyWell/Volve%20Oil%20Field%3A%20Production%20Performance%20%26%20Water%20Cut%20Dynamics#2)**

![Volve Production Dashboard](images/volve_dashboard.png) 
