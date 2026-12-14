/* ==========================================================================
   schema.sql   YOUR TABLES                        (Part 4, Step 3 of the guide)
   The app runs this file first, every time it starts.

   Requirements
     * At least 3 tables, in third normal form.
     * Every table has a primary key:      some_id INTEGER PRIMARY KEY
     * At least 2 foreign keys linking the tables:
           FOREIGN KEY (author_id) REFERENCES authors(author_id)
     * Parent tables first. A table can only point at a table created
       above it.
     * CIS 4720 also: at least one CREATE VIEW and one CREATE TRIGGER,
       added at the bottom of this file in Part 4, Step 12.

   SQLite notes, if you are used to MySQL
     * INTEGER PRIMARY KEY numbers the rows for you. No AUTO_INCREMENT.
     * Use TEXT for words and dates (dates as 'YYYY-MM-DD'), INTEGER for
       whole numbers, REAL for decimals.
     * End every statement with a semicolon.

   Look at projects/library_example/schema.sql for a finished example.
   Write your CREATE TABLE statements below this line.
   ========================================================================== */


-- Step 1: Create the studios table (parent table)
CREATE TABLE studios (
    studio_id INTEGER PRIMARY KEY,
    studio_name TEXT NOT NULL,
    country TEXT
);

-- Step 2: Create the games table
CREATE TABLE games (
    game_id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    genre TEXT NOT NULL,
    release_year INTEGER,
    platform TEXT,
    studio_id INTEGER NOT NULL,
    FOREIGN KEY (studio_id) REFERENCES studios(studio_id)
);

-- Step 3: Create the play_sessions table
CREATE TABLE play_sessions (
    session_id INTEGER PRIMARY KEY,
    game_id INTEGER NOT NULL,
    hours_played REAL NOT NULL,
    session_date TEXT NOT NULL,
    FOREIGN KEY (game_id) REFERENCES games(game_id)
);

-- Step 4: Create a view showing game playtime statistics
CREATE VIEW IF NOT EXISTS game_playtime_summary AS
SELECT
    games.game_id,
    games.title AS game_title,
    studios.studio_name,
    COUNT(play_sessions.session_id) AS total_sessions,
    COALESCE(SUM(play_sessions.hours_played), 0) AS total_hours
FROM games
JOIN studios
    ON games.studio_id = studios.studio_id
LEFT JOIN play_sessions
    ON games.game_id = play_sessions.game_id
GROUP BY games.game_id;

-- Step 5: Prevent invalid play session hours
CREATE TRIGGER IF NOT EXISTS validate_play_session_hours
BEFORE INSERT ON play_sessions
FOR EACH ROW
WHEN NEW.hours_played <= 0
BEGIN
    SELECT RAISE(ABORT, 'Hours played must be greater than zero');
END;
