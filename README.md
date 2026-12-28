<div align="center">

# 🌈 Tech Layoffs & AI Survival Analytics

### Which companies are laying off, why — and which skills survive the AI generation?

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power%20BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Statistics](https://img.shields.io/badge/Statistics-FF2E9A?style=for-the-badge)
![Google Colab](https://img.shields.io/badge/Google%20Colab-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white)

**A real-time Data Analyst project by [Jagan Ambati](https://github.com/Ambati4422)**  
Data Analyst · Hyderabad, India

[🌐 Portfolio](https://bucolic-bavarois-e06cf7.netlify.app) · [💼 LinkedIn](https://www.linkedin.com/in/ambati-jagan2002) · [🐙 GitHub](https://github.com/Ambati4422)

</div>

---

## 🎯 The story

Every week there is a new headline: another company, another layoff round, another "AI will replace jobs" debate. This project replaces opinions with data. It answers three questions:

1. 🏢 **Who is laying off the most, where, and when?**
2. ❓ **Why are layoffs happening — is AI really the reason?**
3. 🛡️ **Which skills survive in IT, and what should I learn next?**

The project combines a cleaned historical layoff dataset, a real-time layoff-news collector, and a live skill-demand tracker, then presents everything in a 5-page extra-colourful Power BI dashboard.

## 🔢 Key findings

| Metric | Value |
|---|---:|
| Employees laid off (cleaned history) | **383,659** |
| Layoff events analysed | **1,995** |
| Companies affected | **1,633** |
| Countries affected | **51** |
| India employees laid off | **35,993** (9.4% of total, 2nd after the US) |
| Average percentage cut per event | **25.8%** |
| Biggest company total | **Amazon — 18,150** |
| Worst single month | **January 2023 — 84,714** |
| AI mentioned in recent layoff headlines | **23 of 74 headlines (31.1%)** |
| Most demanded skill in live snapshot | **Communication — 63.6%** of sampled postings |

- 🥇 **Amazon (18,150)**, Google (12,000) and Meta (11,000) are the top three companies overall. In the latest year in the data (2023, partial to March), Google leads with 12,000.
- 🛍️ **Consumer (44,782)** and **Retail (43,613)** are the hardest-hit industries, followed by Other (36,289) and Transportation (31,248).
- 🇺🇸 The **United States accounts for 256,559 (66.9%)** of all layoffs; 🇮🇳 **India is second with 35,993** across 140 events. India's average cut (31.9%) is deeper than the US average (25.2%).
- 🌊 Layoffs come in **waves, not evenly**: 2022 alone had 160,661 layoffs, and January 2023 (84,714) plus November 2022 (53,451) are statistical spike months (z-scores 4.36 and 2.53).
- 🔁 **58 companies laid off in 3 or more rounds.** Loft repeated most often (6 events); Uber, Swiggy and WeWork had 5 each.
- 🚀 **Post-IPO giants cut the most people** (204,132; 53.2% of the total) but **startups cut deeper**: seed-stage companies averaged a 70.2% workforce cut, and 116 events were 100% cuts.
- 💰 **Funding does not protect employees**: the correlation between funds raised and percentage cut is only **−0.07** (n = 1,434).
- 🤖 In the real-time news layer, **AI/Automation appeared in 23 of 74 headlines (31.1%)**, cost-cutting in 3 (4.1%), and 48 headlines (64.9%) stated no clear reason — so "AI did it" is a stated reason in headlines, not proven causation.
- 🧠 In the live skill snapshot, **Communication (63.6%)**, **AI/GenAI (27.3%)** and **React (27.3%)** lead, followed by AWS, JavaScript and Docker (18.2% each). This first snapshot is small (11 jobs), so it is a directional signal to refresh weekly, not a census.

Full answers to all 15 business questions: **[docs/business-questions-answers.md](docs/business-questions-answers.md)**

## 📊 The dashboard — 5 pages

The final dashboard design is the **extra-colourful v3** Power BI file in [`powerbi/`](powerbi/README.md), built from my cleaned data and DAX measures. The images below are previews rendered from the same CSV data.

### 1️⃣ Layoff Overview — KPI cards, top companies, layoff waves, industries
![Layoff Overview](images/preview-v3-1-layoff-overview.png)

### 2️⃣ Company Deep-Dive — repeat layoffs, countries, stages, India focus
![Company Deep-Dive](images/preview-v3-2-company-deep-dive.png)

### 3️⃣ Why Layoffs Happen — news reasons + statistics findings
![Why Layoffs Happen](images/preview-v3-3-why-layoffs-happen.png)

### 4️⃣ Skills That Survive — live skill demand vs my skills
![Skills That Survive](images/preview-v3-4-skills-that-survive.png)

### 5️⃣ AI Survival Roadmap — what to learn next
![AI Survival Roadmap](images/preview-v3-5-ai-survival-roadmap.png)

## 🧰 Tools & skills used

| Skill | Where it is used in this project |
|---|---|
| 🐍 Python (Pandas, NumPy) | Data cleaning, EDA, news collection, skill extraction in Google Colab |
| 🗄️ SQL | Company/industry/country analysis, repeat-layoff `HAVING` query, industry-share subquery — see [`sql/analysis_queries.sql`](sql/analysis_queries.sql) |
| 📈 Statistics | Pearson correlation, Welch's t-test, z-score spike detection |
| 📊 Power BI (DAX, Power Query) | 5-page dashboard, 6 DAX KPI measures, slicers — see [`powerbi/README.md`](powerbi/README.md) |
| 🌐 APIs / RSS | Google News RSS for real-time layoff headlines; Remotive API for live job postings (no keys needed) |
| 📓 Jupyter / Google Colab | 4 notebooks, one per project layer |
| 📝 Documentation | Business questions & answers, data dictionary, methodology and limitations |

## 🔄 Data sources & pipeline

```text
Historical layoffs (public Layoffs.fyi-style dataset, Mar 2020 – Mar 2023)
        │  Notebook 1: clean + EDA
        ▼
data/layoffs_cleaned.csv  (1,995 events)
        │
Google News RSS (real-time, last 7 days) ── Notebook 2: collect + classify reasons
        ▼
data/layoff_news_2026-12-27.csv  (74 headlines)
        │
Remotive live jobs API ── Notebook 3: extract 20 skills + compare with my skills
        ▼
data/skill_demand_2026-12-27.csv  (20 skills, 11-job snapshot)
        │
Notebook 4: SQL (SQLite) + statistics  →  Power BI: 5-page dashboard + DAX KPIs
```

| Notebook | What it does |
|---|---|
| [`01_layoffs_data_cleaning_eda.ipynb`](notebooks/01_layoffs_data_cleaning_eda.ipynb) | Load, quality-check and clean historical layoffs; top company/industry/country; waves; India focus |
| [`02_realtime_layoff_news.ipynb`](notebooks/02_realtime_layoff_news.ipynb) | Collect recent layoff headlines from Google News RSS; classify reasons; deduplicate; save dated CSV |
| [`03_skill_demand.ipynb`](notebooks/03_skill_demand.ipynb) | Fetch live Remotive jobs; extract demand for 20 skills; compare against my skills; save dated CSV |
| [`04_sql_analysis.ipynb`](notebooks/04_sql_analysis.ipynb) | SQLite SQL analysis + correlation, t-test and z-score statistics |

## ❓ Business questions answered

All 15 questions — top companies, hardest-hit industries, India vs US, layoff waves, repeat layoffs, startup vs post-IPO depth, AI-attributed share, funding protection, most demanded skills, my personal skill gap and a 6-month survival roadmap — are answered with real numbers in **[docs/business-questions-answers.md](docs/business-questions-answers.md)**.

Column definitions and KPI formulas: **[docs/data-dictionary.md](docs/data-dictionary.md)**

## ▶️ How to run / refresh

1. Open any notebook in Google Colab (or Jupyter) and run the cells top to bottom.
2. Notebook 1 rebuilds `layoffs_cleaned.csv`. Notebooks 2 and 3 collect fresh dated snapshots — run Notebook 2 daily and Notebook 3 weekly to build the real-time trend.
3. Notebook 4 needs `layoffs_cleaned.csv` uploaded to the Colab session.
4. For the dashboard, open the PBIX in Power BI Desktop and refresh; to load a newer snapshot, use **Transform data → Data source settings** and point each table to the newest dated CSV. Details in [`powerbi/README.md`](powerbi/README.md).

No API keys or secrets are needed anywhere in this project.

## ⚠️ Honest limitations

- The historical dataset ends in **March 2023**, so 2023 is a partial year — its total must not be compared directly with full years.
- Public layoff compilations do not capture every layoff; counts change as sources update.
- News reasons come from **headline keyword classification**. Headlines can duplicate the same event across outlets, and a stated reason (including "AI") is not proven causation. Headlines carry a `validated` flag for manual checking before KPI use.
- The first skill-demand snapshot covers only **11 live jobs** from a remote-job board. It is a directional demand signal, not an India-wide census; weekly refreshes will make the trend meaningful.
- Correlation and t-test results describe association in this dataset, not cause and effect.

## 👤 Author

**Jagan Ambati** — Data Analyst, Hyderabad, India  
🌐 [Portfolio](https://bucolic-bavarois-e06cf7.netlify.app) · 💼 [LinkedIn](https://www.linkedin.com/in/ambati-jagan2002) · 🐙 [GitHub](https://github.com/Ambati4422)

*Built step by step: collect real data → clean it → question it with SQL and statistics → show it in Power BI → decide what to learn next.*
