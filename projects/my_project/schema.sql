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

-- Stores NFL teams and their conference and division information
CREATE TABLE teams (
    team_id INTEGER PRIMARY KEY,
    team_name TEXT NOT NULL UNIQUE,
    city TEXT NOT NULL,
    conference TEXT NOT NULL
        CHECK (conference IN ('AFC', 'NFC')),
    division TEXT NOT NULL
        CHECK (division IN ('North', 'South', 'East', 'West'))
);

-- Stores player information and connects each player to a team
CREATE TABLE players (
    player_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    position TEXT NOT NULL,
    jersey_number INTEGER NOT NULL,
    birth_date TEXT NOT NULL,
    team_id INTEGER NOT NULL,
    FOREIGN KEY (team_id) REFERENCES teams(team_id)
);

-- Stores individual player statistics for each NFL season
CREATE TABLE player_stats (
    stat_id INTEGER PRIMARY KEY,
    player_id INTEGER NOT NULL,
    season INTEGER NOT NULL,
    games_played INTEGER NOT NULL CHECK (games_played >= 0),
    passing_yards INTEGER NOT NULL DEFAULT 0,
    rushing_yards INTEGER NOT NULL DEFAULT 0,
    receiving_yards INTEGER NOT NULL DEFAULT 0,
    passing_touchdowns INTEGER NOT NULL DEFAULT 0
        CHECK (passing_touchdowns >= 0),
    rushing_touchdowns INTEGER NOT NULL DEFAULT 0
        CHECK (rushing_touchdowns >= 0),
    receiving_touchdowns INTEGER NOT NULL DEFAULT 0
        CHECK (receiving_touchdowns >= 0),
    interceptions_thrown INTEGER NOT NULL DEFAULT 0
        CHECK (interceptions_thrown >= 0),
    FOREIGN KEY (player_id) REFERENCES players(player_id),
    UNIQUE (player_id, season)
);

-- Creates a reusable view combining players and their teams
CREATE VIEW player_directory AS
SELECT
    p.player_id,
    p.first_name || ' ' || p.last_name AS player_name,
    t.team_name,
    p.position,
    p.jersey_number,
    t.conference
FROM players p
JOIN teams t ON p.team_id = t.team_id;

-- Prevents new players from having invalid jersey numbers
CREATE TRIGGER validate_jersey_number
BEFORE INSERT ON players
FOR EACH ROW
WHEN NEW.jersey_number NOT BETWEEN 0 AND 99
     OR typeof(NEW.jersey_number) != 'integer'
BEGIN
    -- Rejects the insert and displays an error message
    SELECT RAISE(ABORT,
        'Jersey number must be a whole number between 0 and 99');
END;