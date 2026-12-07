/* search.sql   SEARCH PAGE: rows that match what the visitor typed      (Part 4, Step 9 of the guide)
   Returns many rows, with a column named id, just like list.sql.
   Placeholders:  :term   the words typed in the search box
   '%' || :term || '%' glues a % on each side of the search words, so
   LIKE finds them anywhere in the text. || is how SQLite joins text
   (MySQL uses CONCAT). In SQLite, LIKE ignores upper and lower case.
   The words go in through the :term placeholder, never pasted into the
   SQL itself. That is what keeps the search safe from SQL injection.

   The library version: projects/library_example/queries/search.sql
   Write your SQL below this comment. */

-- Searches players by name, team, or position
SELECT
    p.player_id AS id,
    p.first_name || ' ' || p.last_name AS "Player",
    t.team_name AS "Team",
    p.position AS "Position",
    p.jersey_number AS "Jersey Number",
    t.conference AS "Conference"
FROM players p
JOIN teams t ON p.team_id = t.team_id
WHERE (p.first_name || ' ' || p.last_name)
          LIKE '%' || :term || '%'
   OR t.team_name LIKE '%' || :term || '%'
   OR p.position LIKE '%' || :term || '%'
ORDER BY p.last_name, p.first_name;