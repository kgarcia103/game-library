/* list.sql   BROWSE PAGE: every item in a table      (Part 4, Step 6 of the guide)
   Returns many rows. Must include a column named id: the page hides it
   and uses it to link each row to its detail page. Every other column
   is shown, with its alias as the column heading.
   Placeholders: none.

   The library version: projects/library_example/queries/list.sql
   Write your SQL below this comment. */


-- Display all games with their development studios
SELECT
    games.game_id AS id,
    games.title AS "Game Title",
    games.genre AS "Genre",
    games.release_year AS "Release Year",
    games.platform AS "Platform",
    studios.studio_name AS "Developer"
FROM games
INNER JOIN studios
    ON games.studio_id = studios.studio_id
ORDER BY games.title ASC;
