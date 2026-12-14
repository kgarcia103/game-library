/* detail_related.sql   DETAIL PAGE: the table under the item      (Part 4, Step 8 of the guide)
   Returns many rows that belong to the item on the detail page, shown as
   a table. Its heading is DETAIL_RELATED_TITLE in settings.py.
   Placeholders:  :id   the same id as detail.sql

   The library version: projects/library_example/queries/detail_related.sql
   Write your SQL below this comment. */


-- Show all play sessions belonging to the selected game
SELECT
    session_date AS "Session Date",
    hours_played AS "Hours Played"
FROM play_sessions
WHERE game_id = :id
ORDER BY session_date ASC;
