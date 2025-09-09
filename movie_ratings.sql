-- Week 2A: Movie Ratings Database
-- Author: Kevin Martin
-- Purpose: Create schema, create table, insert data, quick verification.

-- 1) Create and select the database
CREATE DATABASE IF NOT EXISTS movie_ratings;
USE movie_ratings;

-- 2) Recreate the table (safe if re-run)
DROP TABLE IF EXISTS ratings;
CREATE TABLE ratings (
  id     INT AUTO_INCREMENT PRIMARY KEY,
  name   VARCHAR(50)  NOT NULL,
  movie  VARCHAR(100) NOT NULL,
  rating INT          NOT NULL
  -- For MySQL 8.0+, you could add a check:
  -- , CONSTRAINT rating_range CHECK (rating BETWEEN 1 AND 5)
);

-- 3) Insert 30 rows
INSERT INTO ratings (name, movie, rating) VALUES
('Fedie',  'Jurassic World',     4),
('Fedie',  'The Dark Knight',    5),
('Fedie',  'The Godfather',      3),
('Fedie',  'Avatar',             4),
('Fedie',  'Avengers: Endgame',  5),
('Fedie',  'The Old Guard',      3),

('Bishop', 'Jurassic World',     3),
('Bishop', 'The Dark Knight',    4),
('Bishop', 'The Godfather',      5),
('Bishop', 'Avatar',             3),
('Bishop', 'Avengers: Endgame',  4),
('Bishop', 'The Old Guard',      4),

('Tim',    'Jurassic World',     5),
('Tim',    'The Dark Knight',    5),
('Tim',    'The Godfather',      4),
('Tim',    'Avatar',             4),
('Tim',    'Avengers: Endgame',  5),
('Tim',    'The Old Guard',      3),

('Chris',  'Jurassic World',     4),
('Chris',  'The Dark Knight',    4),
('Chris',  'The Godfather',      5),
('Chris',  'Avatar',             5),
('Chris',  'Avengers: Endgame',  4),
('Chris',  'The Old Guard',      3),

('Cody',   'Jurassic World',     3),
('Cody',   'The Dark Knight',    4),
('Cody',   'The Godfather',      4),
('Cody',   'Avatar',             3),
('Cody',   'Avengers: Endgame',  4),
('Cody',   'The Old Guard',      3);

-- 4) Quick verification
SELECT COUNT(*) AS total_rows FROM ratings;  -- expect 30
SELECT * FROM ratings WHERE name IS NULL OR movie IS NULL OR rating IS NULL;  -- expect 0 rows

SHOW TABLES;                       -- should list ratings
SELECT COUNT(*) FROM ratings;      -- should be 30
SELECT * FROM ratings LIMIT 10;    -- should show real rows

