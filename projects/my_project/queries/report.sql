/* report.sql   REPORT PAGE: a summary with GROUP BY      (Part 4, Step 10 of the guide)
   Returns one row per group. If the LAST column is a number, the page
   also draws a bar for it, so put the number you want to compare last.
   Placeholders: none.

   The library version: projects/library_example/queries/report.sql
   Write your SQL below this comment. */


-- Count the number of games in each genre
SELECT
    genre AS "Game Genre",
    COUNT(*) AS "Number of Games"
FROM games
GROUP BY genre
ORDER BY COUNT(*) DESC, genre ASC;
