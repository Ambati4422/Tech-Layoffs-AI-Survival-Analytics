# Data Dictionary
### Tech Layoffs & AI Survival Analytics

## Table 1 — `data/layoffs_cleaned.csv` (1,995 rows)

Cleaned historical layoff events, 11 Mar 2020 – 6 Mar 2023. One row = one layoff event at one company.

| Column | Type | Definition |
|---|---|---|
| `company` | text | Company name, trimmed of extra spaces |
| `location` | text | HQ city / location as reported in the source |
| `industry` | text | Industry label (standardised, e.g. Crypto variants merged into `Crypto`, `Fin-Tech` merged into `Finance`); 4 rows missing |
| `total_laid_off` | number | Employees laid off in this event; 378 rows missing (event kept because percentage is known) |
| `percentage_laid_off` | decimal 0–1 | Share of workforce laid off (0.25 = 25%); 423 rows missing; 1.0 = full shutdown |
| `date` | date | Event date; 1 row missing |
| `stage` | text | Funding stage (Seed, Series A–J, Post-IPO, Acquired, Private Equity, Subsidiary, Unknown); 5 rows missing |
| `country` | text | HQ country, trailing periods removed (e.g. `United States.`) |
| `funds_raised_millions` | number | Total funds raised, in millions of USD; 165 rows missing |
| `year` | number | Year extracted from `date` (derived in Notebook 1) |
| `month` | text `YYYY-MM` | Month extracted from `date` (derived in Notebook 1), used for the layoff-waves trend |

Cleaning rules applied in Notebook 1: duplicate rows dropped; company names trimmed; country trailing periods removed; industry variants standardised; dates parsed with errors coerced; rows dropped only when **both** `total_laid_off` and `percentage_laid_off` were missing.

## Table 2 — `data/layoff_news_2026-12-27.csv` (74 rows)

Real-time layoff headlines collected from Google News RSS (last 7 days at collection time). One row = one headline, not necessarily one unique layoff event.

| Column | Type | Definition |
|---|---|---|
| `seendate` | text | Headline publication date/time from the RSS feed |
| `title` | text | Headline text; exact-title duplicates removed |
| `domain` | text | News outlet / source name |
| `url` | text | Link to the article |
| `reason` | text | Reason classified from headline keywords: `AI / Automation`, `Cost Cutting / Slowdown`, `Restructuring`, `Shutdown / Funding`, `Performance`, or `Other / Not Stated` |
| `validated` | text | Manual validation flag (`No` until a human confirms the headline is a real, unique layoff event) |
| `collected_date` | date | Date this snapshot was collected |

## Table 3 — `data/skill_demand_2026-12-27.csv` (20 rows)

Live skill demand extracted from Remotive job postings. One row = one tracked skill. First snapshot: 11 jobs, so percentages move in steps of about 9.1%.

| Column | Type | Definition |
|---|---|---|
| `skill` | text | One of 20 tracked skills (SQL, Python, Power BI, Tableau, Excel, BigQuery, AWS, Azure, Google Cloud, Snowflake, dbt, Machine Learning, AI / GenAI, Statistics, Communication, JavaScript, React, Java, Kubernetes, Docker) |
| `jobs` | number | Postings whose title/description mention the skill |
| `demand_percent` | number | `jobs ÷ total postings pulled × 100` |
| `jagan_status` | text | `I have this` or `Learn next`, comparing demand with my current stack |
| `collected_date` | date | Date this snapshot was collected |

## KPI definitions

| KPI | Formula |
|---|---|
| Total Laid Off | `SUM(total_laid_off)` over cleaned events |
| Layoff Events | `COUNTROWS(layoffs_cleaned)` |
| Companies Affected | `DISTINCTCOUNT(company)` |
| Countries Affected | `DISTINCTCOUNT(country)` |
| Avg % Cut | `AVERAGE(percentage_laid_off)` |
| India Laid Off | Total Laid Off filtered to `country = "India"` |
| Repeat Layoff Company | Company with `COUNT(events) >= 3` |
| AI Headline Share | Headlines classified `AI / Automation` ÷ total headlines collected |
| Skill Demand Index | Postings mentioning a skill ÷ total postings pulled that week |
| Skill Growth | (this week's index − 4-week average index) ÷ 4-week average index |

## Notes

- The three tables have different grains (events vs headlines vs skills) and are **not joined** to each other in Power BI; each dashboard page uses the table that matches its question.
- 2023 in Table 1 is partial (January to 6 March) and must not be compared directly with full years.
- Headline reasons in Table 2 are stated reasons from keywords, not proven causation.
