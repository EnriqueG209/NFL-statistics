/* report.sql   REPORT PAGE: a summary with GROUP BY      (Part 4, Step 10 of the guide)
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.

   The library version: projects/library_example/queries/report.sql
   Write your SQL below this comment. */

-- Summarizes recorded offensive production by current team
SELECT
    t.team_name AS "Team",
    COUNT(DISTINCT p.player_id) AS "Players",
    SUM(s.passing_yards) AS "Passing Yards",
    SUM(s.rushing_yards) AS "Rushing Yards",
    SUM(s.receiving_yards) AS "Receiving Yards",
    SUM(s.rushing_touchdowns + s.receiving_touchdowns)
        AS "Touchdowns Scored"
FROM teams t
JOIN players p ON t.team_id = p.team_id
JOIN player_stats s ON p.player_id = s.player_id
WHERE s.season = 2025
GROUP BY t.team_id, t.team_name
ORDER BY "Touchdowns Scored" DESC;