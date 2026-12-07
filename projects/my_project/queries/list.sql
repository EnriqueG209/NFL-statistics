/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */

-- Displays the player directory using the saved view
SELECT
    player_id AS id,
    player_name AS "Player",
    team_name AS "Team",
    position AS "Position",
    jersey_number AS "Jersey Number",
    conference AS "Conference"
FROM player_directory
ORDER BY player_name;
