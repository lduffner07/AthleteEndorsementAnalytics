
-- Beyond the Game: Athlete Endorsement Analytics
-- Dataset: 2014-2021
-- Database: SQLite
-- 240 athlete-year observations


-- 1. Top 10 annual total earnings records

SELECT player, sport, year, endorsements, total_earnings
FROM athlete_earnings
ORDER BY total_earnings DESC
LIMIT 10;


-- 2. Top 10 annual endorsement earnings records

SELECT player, sport, year, endorsements
FROM athlete_earnings
ORDER BY endorsements DESC
LIMIT 10;


-- 3. Average endorsement earnings by sport

SELECT sport, AVG(endorsements) AS avg_endorsements
FROM athlete_earnings
GROUP BY sport
ORDER BY avg_endorsements DESC;


-- 4. Average endorsements excluding Roger Federer

SELECT sport, AVG(endorsements) AS avg_endorsements
FROM athlete_earnings
WHERE player != 'Roger Federer'
GROUP BY sport
ORDER BY avg_endorsements DESC;


-- 5. Average endorsement reliance by sport

SELECT sport, AVG(endorsement_pct) AS avg_endorsement_pct
FROM athlete_earnings
GROUP BY sport
ORDER BY avg_endorsement_pct DESC;


-- 6. Average endorsement reliance excluding Federer

SELECT sport, AVG(endorsement_pct) AS avg_endorsement_pct
FROM athlete_earnings
WHERE player != 'Roger Federer'
GROUP BY sport
ORDER BY avg_endorsement_pct DESC;


-- 7. Historical endorsement trends by sport

SELECT sport, year, AVG(endorsements) AS avg_endorsements
FROM athlete_earnings
GROUP BY sport, year
ORDER BY sport, year;


-- 8. Endorsement earnings growth from 2014 to 2021

WITH sport_growth AS (
    SELECT sport,
           AVG(CASE WHEN year = 2014
               THEN endorsements END) AS start_avg,
           AVG(CASE WHEN year = 2021
               THEN endorsements END) AS end_avg
    FROM athlete_earnings
    GROUP BY sport
)
SELECT sport,
       start_avg,
       end_avg,
       (end_avg - start_avg) / start_avg * 100 AS growth_pct
FROM sport_growth
ORDER BY growth_pct DESC;


-- 9. Top 3 annual endorsement records per sport

WITH ranked_athletes AS (
    SELECT player,
           sport,
           year,
           endorsements,
           ROW_NUMBER() OVER (
               PARTITION BY sport
               ORDER BY endorsements DESC, year DESC, player ASC
           ) AS endorsement_rank
    FROM athlete_earnings
)
SELECT *
FROM ranked_athletes
WHERE endorsement_rank <= 3
ORDER BY sport, endorsement_rank;


-- 10. Top 10 cumulative endorsement earners
-- Based on observed athlete-year records

SELECT player, sport,
       SUM(endorsements) AS total_endorsements
FROM athlete_earnings
GROUP BY player, sport
ORDER BY total_endorsements DESC
LIMIT 10;

