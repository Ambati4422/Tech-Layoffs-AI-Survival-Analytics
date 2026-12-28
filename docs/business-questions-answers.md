# Business Questions & Answers
### Tech Layoffs & AI Survival Analytics

Every answer below comes from the data in this repo: `data/layoffs_cleaned.csv` (1,995 cleaned events, 11 Mar 2020 – 6 Mar 2023), `data/layoff_news_2026-12-27.csv` (74 real-time headlines) and `data/skill_demand_2026-12-27.csv` (20 skills from an 11-job live snapshot). Where the data cannot answer a question yet, that is stated plainly instead of guessing.

---

## Layoffs — who, where, when

### Q1. Which company laid off the most employees in total? In the latest year?

**Answer:** Overall, **Amazon laid off the most: 18,150 employees across 3 events (4.7% of all layoffs in the data)**, followed by Google (12,000), Meta (11,000), Salesforce (10,090), Microsoft (10,000) and Philips (10,000). In the latest year in the dataset, **2023 (partial, January–early March), Google leads with 12,000**, then Microsoft (10,000), Ericsson (8,500), Amazon (8,000) and Salesforce (8,000). In 2022, the biggest full year, Meta led with 11,000, just ahead of Amazon's 10,150.

**Insight:** The biggest totals come from a small group of very large companies. The top 3 companies alone account for 41,150 layoffs — more than 10% of the entire dataset.

**Limitation:** 2023 is incomplete in this dataset (it ends 6 March 2023), so the "latest year" ranking will change with fresher data.

### Q2. Which industries are hit hardest?

**Answer:** By employees laid off: **Consumer 44,782 (11.7%)**, **Retail 43,613 (11.4%)**, Other 36,289 (9.5%), Transportation 31,248 (8.1%), Finance 28,559 (7.4%) and Healthcare 25,953 (6.8%). By number of events, Finance has the most rounds (242), then Retail (163) and Healthcare (164).

**Insight:** Consumer-facing businesses — consumer tech, retail, transport, food, travel — dominate the layoff count. These industries hired aggressively during the pandemic boom and corrected hardest afterwards.

**Limitation:** Industry labels come from the source dataset; "Other" (36,289) is a mixed bucket, so its rank should be read carefully.

### Q3. How is India affected vs the US?

**Answer:** The **United States accounts for 256,559 layoffs (66.9%) across 1,294 events**. **India is second with 35,993 (9.4%) across 140 events** and 111 companies — ahead of the Netherlands (17,220) and Sweden (11,264). India's average cut is deeper: **31.9% of workforce per event vs 25.2% in the US**. India's biggest company totals are Byju's (4,000), Swiggy (2,880), Ola (2,800), WhiteHat Jr (2,100) and Bytedance (1,800).

**Insight:** India is the second-most affected country in absolute numbers, and Indian layoff rounds cut a larger share of each company — consistent with many Indian edtech and consumer startups restructuring deeply.

**Limitation:** Country is the company's HQ country in the source data, not necessarily where every affected employee worked.

### Q4. Are layoffs wave-based or seasonal?

**Answer:** Clearly **wave-based**. Yearly totals: 2020 = 80,998; 2021 = 15,823; 2022 = 160,661; 2023 partial (to 6 Mar) = 125,677. The worst months are **January 2023 (84,714)** and **November 2022 (53,451)** — both statistical spikes with z-scores of 4.36 and 2.53, far above the monthly average of about 10,369. The COVID shock shows in April–May 2020 (26,710 and 25,804), then 2021 was quiet, then the 2022–23 correction wave hit.

**Insight:** Layoffs cluster around economic shocks and correction periods, not a fixed season. January 2023 alone had more layoffs than the whole of 2020.

**Limitation:** 2023 is partial, and monthly totals depend on when layoffs were publicly reported.

### Q5. Which companies lay off repeatedly?

**Answer:** **58 companies have 3 or more layoff events.** Loft repeated most often with **6 events** (1,289 employees). Uber, Swiggy and WeWork had **5 events each** (Uber's total is 7,585). Salesforce, Ola, Gopuff, OYO, Shopify, Vedantu, Blend, Argo AI, Netflix, Bounce and Latch each had 4 events.

**Insight:** Repeat layoffs are a warning sign of a company still searching for a sustainable model. For an employee, a company with repeated rounds is higher-risk than one that cut once and stabilised.

**Limitation:** Event counts depend on public reporting; small rounds may be missing.

### Q6. Do startups or post-IPO giants cut deeper?

**Answer:** It depends on the measure. **Post-IPO companies cut the most people: 204,132 (53.2% of all layoffs) across 382 events**, but their average cut is only **15.8%** of workforce (median 11%). **Startups cut deeper**: seed-stage companies averaged a **70.2%** cut (median 82%), Series A averaged 38.4%, and Series B 32.2%. There were **116 events with a 100% cut** (full shutdowns), mostly at Unknown (34), Seed (23), Series B (19) and Series A (13) stages. A Welch's t-test confirms the difference: Post-IPO average cut 15.8% vs 28.3% for all other stages combined, **p < 0.001**.

**Insight:** Giants produce the headline numbers; startups produce the deepest personal impact. Job security risk is highest where funding is earliest.

---

## Why — reasons

### Q7. What share of layoffs is attributed to AI/automation, and is it rising?

**Answer:** In the real-time news layer collected on 27 Dec 2026, **AI/Automation appeared in 23 of 74 headlines (31.1%)**. Cost Cutting / Slowdown appeared in 3 (4.1%), and **48 headlines (64.9%) stated no clear reason**. Whether the AI share is *rising* cannot be answered from one day's snapshot — that needs the daily collection repeated over weeks, which is exactly how Notebook 2 is designed to be used.

**Insight:** AI is now the single most-named reason in layoff headlines, but most headlines still give no clear reason, so any "AI share" number must be quoted with that caveat.

**Limitation:** This is headline keyword classification, not verified company statements, and the same event can appear in multiple headlines. The `validated` flag in the CSV marks headlines still needing manual confirmation.

### Q8. Is "AI" the real reason or cost-cutting rebranded?

**Answer:** The data cannot prove either way — and saying so is the honest answer. What the data does show: AI is named in 31.1% of headlines while explicit cost-cutting is named in only 4.1%, and 64.9% name nothing. Historically, the biggest layoff waves in the dataset (2022–23) were driven by post-pandemic over-hiring corrections at companies like Amazon, Meta and Google — before the current AI narrative. A stated reason in a headline is a company's public explanation, not verified causation.

**Insight:** For an analyst, the safe interview answer is: "AI is increasingly the stated reason, but the historical data shows layoffs mainly follow hiring booms and economic corrections. I treat AI attribution as a stated reason to track, not a proven cause."

### Q9. Does funding protect employees?

**Answer:** Barely, if at all. The Pearson correlation between funds raised and percentage of workforce laid off is **−0.07 (n = 1,434)** — essentially no linear relationship. (The Spearman rank correlation is −0.39, meaning higher-funded companies tend to cut a smaller *share*, mainly because they are larger; but funding alone does not prevent deep cuts.)

**Insight:** A well-funded logo on a resume is not job security. Company stage and business model matter more than total funds raised.

---

## Skills — survival

### Q10. Which skills appear most in today's IT job postings?

**Answer:** In the first live snapshot (Remotive remote jobs, 27 Dec 2026, 11 jobs): **Communication 63.6%** (7 of 11 postings), **AI/GenAI 27.3%**, **React 27.3%**, then **AWS, JavaScript and Docker at 18.2%** each, and Python, SQL, Excel, Machine Learning, Java, Azure and Kubernetes at 9.1% each. Power BI, Tableau, BigQuery, Statistics, dbt, Snowflake and Google Cloud did not appear in this small sample.

**Insight:** Communication is the most demanded skill even in technical postings, and AI/GenAI has entered the top group. Zero counts for BI tools say more about the tiny, remote-board sample than about the real market.

**Limitation:** 11 jobs from a remote-job board is a directional signal, not an India-wide census. Weekly refreshes with a larger pull are needed before ranking skills confidently.

### Q11. Which skills are growing fastest?

**Answer:** This cannot be answered from a single snapshot — growth needs at least two points in time. The project is set up for it: Notebook 3 saves a dated CSV each run, and the KPI definitions are Skill Demand Index (postings mentioning a skill ÷ total postings that week) and Skill Growth (this week's index vs the 4-week average). The 27 Dec 2026 snapshot is the baseline.

**Insight:** Designing the measurement correctly matters more than inventing a growth number from one pull.

### Q12. Data Analyst vs AI/ML Engineer — skill overlap and gap?

**Answer:** From the 20-skill dictionary tracked in this project, the shared core is **SQL, Python, Statistics and Communication**. The analyst side adds **Power BI, Tableau, Excel and BigQuery**; the AI/ML side adds **AI/GenAI, Machine Learning, AWS/Azure, Docker and Kubernetes**. In the live snapshot, the AI-side skills (AI/GenAI 27.3%, AWS/Docker 18.2%) appear more often than the classic BI tools.

**Insight:** An analyst who adds GenAI workflow skills and basic cloud knowledge moves toward the AI side without abandoning the analyst core — that overlap zone is where demand is growing.

### Q13. What does WEF say vs what postings say?

**Answer:** The World Economic Forum's Future of Jobs Report 2025 (the benchmark noted in the project blueprint) expects **39% of workers' core skills to change by 2030**, with **AI and big data the fastest-growing skill** and **analytical thinking remaining a top core skill**. Our live snapshot points the same way: AI/GenAI is already joint-second (27.3%) and Communication — a human, analytical-adjacent skill — is first (63.6%).

**Insight:** Global benchmark and live postings agree: technical AI skills plus human analytical/communication skills is the survival combination.

**Limitation:** The WEF figures are a cited benchmark, not computed from this repo's data; our posting sample is small.

### Q14. What is Jagan's personal skill gap?

**Answer:** My current stack — SQL, Python, Power BI, Tableau, Excel, BigQuery, Statistics, Communication — already covers the No.1 demanded skill (Communication, 63.6%) and the analyst core. The ranked gaps from the snapshot are: **AI/GenAI (27.3%)** first, then **AWS (18.2%)** and **Docker (18.2%)**, then **Machine Learning, Azure and Kubernetes (9.1%)**. React/JavaScript also appear (27.3%/18.2%) but are less relevant to a Data Analyst path.

**Insight:** The highest-value next skill for me is GenAI applied to analytics, followed by one cloud platform's data services.

### Q15. The survival roadmap: what should an IT employee learn in 6 months?

**Answer:** Based on the evidence above, in priority order:

1. **Months 0–2 — Strengthen the core + communication:** SQL, Python and one BI tool done deeply, plus presenting insights clearly. Communication was the No.1 demanded skill (63.6%).
2. **Months 2–4 — Add GenAI workflow:** AI/GenAI (27.3% demand) applied to your own job — data cleaning, SQL generation, report drafting, LLM basics.
3. **Months 4–5 — Add cloud data basics:** AWS or Azure data services (18.2% / 9.1%), since data work is moving to the cloud.
4. **Months 5–6 — One differentiator:** dbt, Snowflake or LLM-app skills, plus a public project (like this one) proving the combination.
5. **Ongoing — Track the market:** refresh the news and skill snapshots weekly; let data, not fear, set the learning order.

**Insight:** Survival in the AI generation is not "learn everything" — it is core skill + AI workflow + communication, proven with real projects.
