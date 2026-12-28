# Power BI Dashboard — Tech Layoffs & AI Survival Analytics

**File:** `Tech_Layoffs_AI_Survival_Dashboard_V3_Extra_Colourful.pbix` (final v3 extra-colourful design)

Open it in **Power BI Desktop**. The three data tables are `layoffs_cleaned`, `layoff_news_2026-12-27` and `skill_demand_2026-12-27`, matching the CSVs in [`../data/`](../data/).

## Pages

| Page | What it shows |
|---|---|
| 1. Layoff Overview | 6 KPI cards, top companies bar chart, monthly layoff-waves line chart, industry bar chart, Year + Country slicers, insight box |
| 2. Company Deep-Dive | Company bar chart, company table (events, total, avg % cut), country and stage charts, Industry/Country/Year slicers, repeat-layoff insight |
| 3. Why Layoffs Happen | News-reason donut, stage chart, statistics findings (correlation, t-test, spike months), recent headlines table |
| 4. Skills That Survive | Skill demand % chart, jobs-per-skill chart, have-vs-learn donut, skill table, sample-size note |
| 5. AI Survival Roadmap | Roadmap, key findings, skill-gap table, limitations & next steps |

Preview images of every page are in [`../images/`](../images/) and shown in the main [README](../README.md). Previews are renders from the same CSV data.

## DAX measures

```DAX
Total Laid Off       = SUM(layoffs_cleaned[total_laid_off])
Layoff Events        = COUNTROWS(layoffs_cleaned)
Companies Affected   = DISTINCTCOUNT(layoffs_cleaned[company])
Countries Affected   = DISTINCTCOUNT(layoffs_cleaned[country])
Avg % Cut            = AVERAGE(layoffs_cleaned[percentage_laid_off])
India Laid Off       = CALCULATE([Total Laid Off], layoffs_cleaned[country] = "India")
```

## Refresh with newer data

1. Run Notebook 2 (daily) and Notebook 3 (weekly) to create newer dated CSVs.
2. In Power BI Desktop: **Transform data → Data source settings**, and point the news and skill tables to the newest dated files (keep the same column names).
3. Click **Refresh**. KPI cards, charts and slicers update automatically.
4. Optional polish: select a bar chart → **Filters pane → category field → Top N** to show only the Top 10 companies/countries.

## Notes

- The three tables are intentionally **not related** to each other — they have different grains (events vs headlines vs skills).
- 2023 historical data is partial (to 6 Mar 2023); the skill snapshot is 11 jobs; news reasons are headline classifications. See the main README's limitations section.
