-- ============================================================
-- COID Query Library
-- 10 representative queries for cross-national cyber analysis
-- PostgreSQL 18 | Jing Tao | EPPS 6354 | April 2026
-- ============================================================


-- Q1: Most Frequently Targeted Countries
-- Which countries appear most often as victims?

SELECT it.country_alpha3,
       c.country_name,
       COUNT(*) AS incident_count
FROM incident_target it
JOIN country c ON it.country_alpha3 = c.country_alpha3
GROUP BY it.country_alpha3, c.country_name
ORDER BY incident_count DESC
LIMIT 10;


-- Q2: Most Active Sponsor States
-- Which states sponsor the most unique operations?

SELECT c.country_name           AS sponsor,
       COUNT(*)                 AS incidents_sponsored
FROM incident i
JOIN country c ON i.sponsor_country = c.country_alpha3
GROUP BY c.country_name
ORDER BY incidents_sponsored DESC
LIMIT 5;


-- Q3: Distribution of Operation Types
-- How are the 7 operation types distributed across all targeting records?

SELECT t.type_name,
       COUNT(*) AS count,
       ROUND(COUNT(*) * 100.0 /
             SUM(COUNT(*)) OVER (), 1) AS pct
FROM incident_target it
JOIN type t ON it.type_id = t.type_id
GROUP BY t.type_name
ORDER BY count DESC;


-- Q4: Distribution of Target Sectors
-- How are targeting records distributed across the 4 victim sectors?

SELECT cat.category_name,
       COUNT(*) AS count,
       ROUND(COUNT(*) * 100.0 /
             SUM(COUNT(*)) OVER (), 1) AS pct
FROM incident_target it
JOIN category cat ON it.category_id = cat.category_id
GROUP BY cat.category_name
ORDER BY count DESC;


-- Q5: Annual Cumulative Incident Trend
-- Year-by-year and running cumulative unique incident counts.

SELECT yr,
       yearly_count,
       SUM(yearly_count) OVER (ORDER BY yr) AS cumulative
FROM (
    SELECT EXTRACT(YEAR FROM incident_date)::INT AS yr,
           COUNT(*) AS yearly_count
    FROM incident
    WHERE incident_date IS NOT NULL
    GROUP BY yr
) t
ORDER BY yr;


-- Q6: Most Active Attacker-Victim Country Pairs
-- Dominant bilateral pairings in the cyber domain.

SELECT c_sp.country_name AS sponsor,
       c_vt.country_name AS victim,
       COUNT(*)           AS incidents
FROM incident i
JOIN country c_sp
    ON i.sponsor_country = c_sp.country_alpha3
JOIN incident_target it
    ON i.incident_id = it.incident_id
JOIN country c_vt
    ON it.country_alpha3 = c_vt.country_alpha3
GROUP BY c_sp.country_name, c_vt.country_name
ORDER BY incidents DESC
LIMIT 10;


-- Q7: China vs. Russia Annual Comparison
-- Side-by-side annual incident counts for the two most active sponsors.

SELECT EXTRACT(YEAR FROM i.incident_date)::INT AS yr,
       COUNT(*) FILTER (WHERE i.sponsor_country = 'CHN') AS china,
       COUNT(*) FILTER (WHERE i.sponsor_country = 'RUS') AS russia
FROM incident i
WHERE i.incident_date IS NOT NULL
  AND i.sponsor_country IN ('CHN', 'RUS')
GROUP BY yr
ORDER BY yr;


-- Q8: Most Common Operation Type Per Sponsor
-- Top-ranked operation type for each of the 8 most active sponsors.

SELECT sponsor, type_name, cnt
FROM (
    SELECT c.country_name AS sponsor,
           t.type_name,
           COUNT(*)       AS cnt,
           RANK() OVER (
               PARTITION BY c.country_name
               ORDER BY COUNT(*) DESC
           ) AS rnk
    FROM incident i
    JOIN country c
        ON i.sponsor_country = c.country_alpha3
    JOIN incident_target it
        ON i.incident_id = it.incident_id
    JOIN type t ON it.type_id = t.type_id
    GROUP BY c.country_name, t.type_name
) sub
WHERE rnk = 1
ORDER BY cnt DESC
LIMIT 8;


-- Q9: Countries Most Targeted in the Government Sector
-- Which countries face the most government-sector targeting?

SELECT c.country_name,
       COUNT(*) AS govt_incidents
FROM incident_target it
JOIN country c
    ON it.country_alpha3 = c.country_alpha3
JOIN category cat
    ON it.category_id = cat.category_id
WHERE cat.category_name = 'Government'
GROUP BY c.country_name
ORDER BY govt_incidents DESC
LIMIT 10;


-- Q10: Incident Volume Before and After 2020
-- Before-after comparison contextualizing the post-2020 acceleration.

SELECT CASE WHEN EXTRACT(YEAR FROM i.incident_date) < 2020
                THEN 'Before 2020'
                ELSE '2020 and after'
       END          AS period,
       COUNT(*)     AS incident_count
FROM incident i
JOIN incident_target it
    ON i.incident_id = it.incident_id
WHERE i.incident_date IS NOT NULL
GROUP BY period
ORDER BY period;
