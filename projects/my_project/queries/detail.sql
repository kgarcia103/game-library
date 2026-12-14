/* detail.sql   DETAIL PAGE: one item, everything about it      (Part 4, Step 7 of the guide)
   Returns ONE row (or none, if the id does not exist). The first column
   after id becomes the page heading; every other column is listed below
   it with its alias as the label.
   Placeholders:  :id   the id of the row that was clicked

   The library version: projects/library_example/queries/detail.sql
   Write your SQL below this comment. */


-- Show details about one game and its development studio
SELECT
    games.game_id AS id,
    games.title AS "Game Title",
    games.genre AS "Genre",
    games.release_year AS "Release Year",
    games.platform AS "Platform",
    studios.studio_name AS "Developer",
    studios.country AS "Studio Country"
FROM games
INNER JOIN studios
    ON games.studio_id = studios.studio_id
WHERE games.game_id = :id;
