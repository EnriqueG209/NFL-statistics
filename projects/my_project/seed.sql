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

-- Adds NFL teams with their locations, conferences, and divisions
INSERT INTO teams
(team_id, team_name, city, conference, division)
VALUES
    (1, '49ers', 'San Francisco', 'NFC', 'West'),
    (2, 'Chiefs', 'Kansas City', 'AFC', 'West'),
    (3, 'Eagles', 'Philadelphia', 'NFC', 'East'),
    (4, 'Cowboys', 'Dallas', 'NFC', 'East'),
    (5, 'Bills', 'Buffalo', 'AFC', 'East'),
    (6, 'Ravens', 'Baltimore', 'AFC', 'North'),
    (7, 'Lions', 'Detroit', 'NFC', 'North'),
    (8, 'Packers', 'Green Bay', 'NFC', 'North'),
    (9, 'Dolphins', 'Miami', 'AFC', 'East'),
    (10, 'Bengals', 'Cincinnati', 'AFC', 'North');

-- Adds fictional offensive players and assigns them to teams
INSERT INTO players
(player_id, first_name, last_name, position,
 jersey_number, birth_date, team_id)
VALUES
    (1, 'Marcus', 'Bennett', 'QB', 12, '1998-04-15', 1),
    (2, 'Jordan', 'Hayes', 'RB', 24, '2000-07-21', 1),
    (3, 'Tyler', 'Brooks', 'QB', 15, '1997-09-12', 2),
    (4, 'Cameron', 'Reed', 'TE', 87, '1999-02-18', 2),
    (5, 'Derek', 'Mitchell', 'QB', 1, '1998-08-07', 3),
    (6, 'Isaiah', 'Coleman', 'WR', 11, '2001-05-14', 3),
    (7, 'Nathan', 'Parker', 'QB', 4, '1996-11-23', 4),
    (8, 'Devin', 'Foster', 'WR', 88, '2000-03-09', 4),
    (9, 'Austin', 'Morgan', 'QB', 17, '1997-06-19', 5),
    (10, 'Caleb', 'Turner', 'RB', 28, '2001-01-25', 5),
    (11, 'Adrian', 'Walker', 'QB', 8, '1998-10-10', 6),
    (12, 'Miles', 'Richardson', 'TE', 89, '1999-12-04', 6),
    (13, 'Logan', 'Harris', 'QB', 16, '1996-04-27', 7),
    (14, 'Ethan', 'Williams', 'WR', 14, '2000-08-30', 7),
    (15, 'Brandon', 'Scott', 'QB', 10, '1999-11-16', 8),
    (16, 'Elijah', 'Cooper', 'RB', 33, '2001-06-08', 8),
    (17, 'Noah', 'Robinson', 'QB', 9, '1998-03-02', 9),
    (18, 'Jayden', 'Phillips', 'WR', 10, '2000-09-17', 9),
    (19, 'Mason', 'Campbell', 'QB', 9, '1997-12-20', 10),
    (20, 'Julian', 'Evans', 'WR', 18, '2001-02-11', 10);

-- Adds simulated season statistics for individual players
INSERT INTO player_stats
(stat_id, player_id, season, games_played,
 passing_yards, rushing_yards, receiving_yards,
 passing_touchdowns, rushing_touchdowns,
 receiving_touchdowns, interceptions_thrown)
VALUES
    (1, 1, 2025, 17, 4250, 210, 0, 31, 3, 0, 10),
    (2, 2, 2025, 16, 0, 1350, 480, 0, 12, 4, 0),
    (3, 3, 2025, 17, 4650, 320, 0, 38, 4, 0, 9),
    (4, 4, 2025, 17, 0, 0, 1120, 0, 0, 9, 0),
    (5, 5, 2025, 16, 3850, 720, 0, 27, 11, 0, 8),
    (6, 6, 2025, 17, 0, 45, 1420, 0, 0, 11, 0),
    (7, 7, 2025, 17, 4400, 180, 0, 34, 2, 0, 12),
    (8, 8, 2025, 17, 0, 35, 1510, 0, 0, 13, 0),
    (9, 9, 2025, 17, 4500, 580, 0, 35, 8, 0, 11),
    (10, 10, 2025, 16, 0, 1180, 390, 0, 10, 3, 0),
    (11, 11, 2025, 17, 3900, 890, 0, 30, 9, 0, 7),
    (12, 12, 2025, 15, 0, 0, 870, 0, 0, 8, 0),
    (13, 13, 2025, 17, 4700, 90, 0, 36, 1, 0, 10),
    (14, 14, 2025, 17, 0, 60, 1480, 0, 1, 12, 0),
    (15, 15, 2025, 16, 4100, 230, 0, 29, 3, 0, 11),
    (16, 16, 2025, 17, 0, 1280, 310, 0, 11, 2, 0),
    (17, 17, 2025, 15, 3950, 110, 0, 28, 1, 0, 9),
    (18, 18, 2025, 17, 0, 80, 1620, 0, 1, 14, 0),
    (19, 19, 2025, 17, 4850, 140, 0, 42, 2, 0, 8),
    (20, 20, 2025, 17, 0, 25, 1580, 0, 0, 15, 0),
    (21, 1, 2024, 16, 3950, 180, 0, 28, 2, 0, 11),
    (22, 2, 2024, 17, 0, 1210, 420, 0, 10, 3, 0),
    (23, 3, 2024, 17, 4420, 290, 0, 35, 3, 0, 10),
    (24, 4, 2024, 16, 0, 0, 980, 0, 0, 7, 0),
    (25, 5, 2024, 17, 3650, 680, 0, 25, 10, 0, 9),
    (26, 6, 2024, 16, 0, 30, 1280, 0, 0, 9, 0),
    (27, 7, 2024, 15, 3980, 150, 0, 29, 1, 0, 11),
    (28, 8, 2024, 17, 0, 20, 1370, 0, 0, 10, 0),
    (29, 9, 2024, 17, 4280, 520, 0, 32, 7, 0, 12),
    (30, 10, 2024, 16, 0, 1090, 350, 0, 8, 2, 0);