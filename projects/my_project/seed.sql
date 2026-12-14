/* ==========================================================================
   seed.sql   YOUR SAMPLE ROWS                     (Part 4, Step 4 of the guide)
   The app runs this right after schema.sql, every time it starts. This is
   the data your site shows, so make it realistic.

   Requirements
     * At least 10 rows in every table.
     * Parent rows first: a row must exist before a foreign key points at it.
     * Text and dates go in single quotes: 'Ana Lopez', '2026-03-15'.
       Numbers and NULL do not.
     * A name with an apostrophe doubles it: 'O''Brien'.

   One INSERT can add many rows, separated by commas:
       INSERT INTO authors (author_id, name) VALUES
           (1, 'Jane Austen'),
           (2, 'Mary Shelley');

   Look at projects/library_example/seed.sql for a finished example.
   Write your INSERT statements below this line.
   ========================================================================== */



-- Step 1: Insert 10 game development studios
INSERT INTO studios (studio_id, studio_name, country)
VALUES
    (1, 'Mojang Studios', 'Sweden'),
    (2, 'Rockstar North', 'United Kingdom'),
    (3, 'Epic Games', 'United States'),
    (4, 'Treyarch', 'United States'),
    (5, 'Nintendo EPD', 'Japan'),
    (6, 'CD Projekt Red', 'Poland'),
    (7, 'FromSoftware', 'Japan'),
    (8, 'Valve', 'United States'),
    (9, 'Naughty Dog', 'United States'),
    (10, 'Bethesda Game Studios', 'United States');


-- Step 2: Insert 10 video games
INSERT INTO games (game_id, title, genre, release_year, platform, studio_id)
VALUES
    (1, 'Minecraft', 'Sandbox', 2011, 'PC', 1),
    (2, 'Grand Theft Auto V', 'Action', 2013, 'PC', 2),
    (3, 'Fortnite', 'Battle Royale', 2017, 'PC', 3),
    (4, 'Call of Duty Black Ops 6', 'Shooter', 2024, 'PC', 4),
    (5, 'The Legend of Zelda Tears of the Kingdom', 'Adventure', 2023, 'Nintendo Switch', 5),
    (6, 'The Witcher 3', 'RPG', 2015, 'PC', 6),
    (7, 'Elden Ring', 'Action RPG', 2022, 'PC', 7),
    (8, 'Half-Life 2', 'Shooter', 2004, 'PC', 8),
    (9, 'The Last of Us Part II', 'Action Adventure', 2020, 'PlayStation 5', 9),
    (10, 'The Elder Scrolls V Skyrim', 'RPG', 2011, 'PC', 10);


-- Step 3: Insert 10 gaming sessions
INSERT INTO play_sessions (session_id, game_id, hours_played, session_date)
VALUES
    (1, 1, 2.5, '2026-12-01'),
    (2, 2, 3.0, '2026-12-02'),
    (3, 3, 1.5, '2026-12-03'),
    (4, 4, 2.0, '2026-12-04'),
    (5, 5, 4.0, '2026-12-05'),
    (6, 6, 3.5, '2026-12-06'),
    (7, 7, 2.0, '2026-12-07'),
    (8, 8, 1.0, '2026-12-08'),
    (9, 9, 2.5, '2026-12-09'),
    (10, 10, 3.0, '2026-12-10');
