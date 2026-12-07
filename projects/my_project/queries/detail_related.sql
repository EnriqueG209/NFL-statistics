/* detail_related.sql   DETAIL PAGE: the table under the item      (Part 4, Step 8 of the guide)
   Returns many rows that belong to the item on the detail page, shown as
   a table. Its heading is DETAIL_RELATED_TITLE in settings.py.
   Placeholders:  :id   the same id as detail.sql

   The library version: projects/library_example/queries/detail_related.sql
   Write your SQL below this comment. */

-- Displays all recorded seasons for the selected player
SELECT
    season AS "Season",
    games_played AS "Games",
    passing_yards AS "Passing Yards",
    rushing_yards AS "Rushing Yards",
    receiving_yards AS "Receiving Yards",
    passing_touchdowns AS "Passing TDs",
    rushing_touchdowns AS "Rushing TDs",
    receiving_touchdowns AS "Receiving TDs",
    interceptions_thrown AS "Interceptions"
FROM player_stats
WHERE player_id = :id
ORDER BY season DESC;