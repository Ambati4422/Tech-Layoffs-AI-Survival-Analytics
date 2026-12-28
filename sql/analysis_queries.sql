-- ============================================================================
-- Tech Layoffs & AI Survival Analytics — SQL analysis queries
-- Table: layoffs  (loaded from data/layoffs_cleaned.csv, 1,995 events)
-- Written in standard SQL; tested in SQLite (Notebook 4) and portable to
-- MySQL / BigQuery with minor dialect changes.
-- ============================================================================

-- 1) Top 15 companies by total employees laid off
SELECT
    company,
    COUNT(*)              AS layoff_events,
    SUM(total_laid_off)   AS total_employees
FROM layoffs
GROUP BY company
ORDER BY total_employees DESC
LIMIT 15;

-- 2) Repeat-layoff companies (3 or more events) — HAVING filter
SELECT
    company,
    COUNT(*)              AS layoff_events,
    SUM(total_laid_off)   AS total_employees
FROM layoffs
GROUP BY company
HAVING COUNT(*) >= 3
ORDER BY layoff_events DESC, total_employees DESC;

-- 3) Industry share of all layoffs — subquery for the grand total
SELECT
    industry,
    COUNT(*)              AS layoff_events,
    SUM(total_laid_off)   AS total_employees,
    ROUND(100.0 * SUM(total_laid_off) /
          (SELECT SUM(total_laid_off) FROM layoffs), 2) AS share_percent
FROM layoffs
WHERE industry IS NOT NULL
GROUP BY industry
ORDER BY total_employees DESC;

-- 4) Top companies in India
SELECT
    company,
    COUNT(*)              AS layoff_events,
    SUM(total_laid_off)   AS total_employees
FROM layoffs
WHERE country = 'India'
GROUP BY company
ORDER BY total_employees DESC
LIMIT 15;

-- 5) Layoffs by year (note: 2023 is partial, Jan–early Mar)
SELECT
    year,
    COUNT(*)              AS layoff_events,
    SUM(total_laid_off)   AS total_employees
FROM layoffs
WHERE year IS NOT NULL
GROUP BY year
ORDER BY year;

-- 6) Layoff waves by month — worst months first
SELECT
    month,
    COUNT(*)              AS layoff_events,
    SUM(total_laid_off)   AS total_employees
FROM layoffs
GROUP BY month
ORDER BY total_employees DESC
LIMIT 10;

-- 7) Countries hit hardest, with average percentage cut
SELECT
    country,
    COUNT(*)                        AS layoff_events,
    SUM(total_laid_off)             AS total_employees,
    ROUND(AVG(percentage_laid_off), 3) AS avg_percentage_cut
FROM layoffs
GROUP BY country
ORDER BY total_employees DESC
LIMIT 15;

-- 8) Funding stage: giants cut most people, startups cut deepest
SELECT
    stage,
    COUNT(*)                        AS layoff_events,
    SUM(total_laid_off)             AS total_employees,
    ROUND(AVG(percentage_laid_off), 3) AS avg_percentage_cut
FROM layoffs
WHERE stage IS NOT NULL
GROUP BY stage
ORDER BY total_employees DESC;

-- 9) India vs United States comparison
SELECT
    country,
    COUNT(*)                        AS layoff_events,
    COUNT(DISTINCT company)         AS companies,
    SUM(total_laid_off)             AS total_employees,
    ROUND(AVG(percentage_laid_off), 3) AS avg_percentage_cut
FROM layoffs
WHERE country IN ('India', 'United States')
GROUP BY country;

-- 10) Full-shutdown events (100% of workforce laid off) by stage
SELECT
    stage,
    COUNT(*) AS shutdown_events
FROM layoffs
WHERE percentage_laid_off >= 1
GROUP BY stage
ORDER BY shutdown_events DESC;
