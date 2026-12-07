/* detail.sql   DETAIL PAGE: one item, everything about it      (Part 4, Step 7 of the guide)
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked

   The library version: projects/library_example/queries/detail.sql
   Write your SQL below this comment. */

-- Displays detailed information about the selected player
SELECT
    p.player_id AS id,
    p.first_name || ' ' || p.last_name AS "Player",
    t.team_name AS "Team",
    t.city AS "City",
    p.position AS "Position",
    p.jersey_number AS "Jersey Number",
    p.birth_date AS "Birth Date",
    t.conference AS "Conference",
    t.division AS "Division",
    (SELECT COUNT(*)
     FROM player_stats s
     WHERE s.player_id = p.player_id) AS "Seasons Recorded"
FROM players p
JOIN teams t ON p.team_id = t.team_id
WHERE p.player_id = :id;
