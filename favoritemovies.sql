-- Command 1: CREATE TABLE
-- This command creates a new table in our database called 'FavoriteMovies'.

CREATE TABLE FavoriteMovies (
   MovieID INT PRIMARY KEY,
   Title VARCHAR(255),
   Director VARCHAR(255),
   ReleaseYear INT
);

-- Command 2: INSERT INTO
-- This command adds new rows of data into our table.
-- Let's add three of our favorite movies.

INSERT INTO FavoriteMovies (MovieID, Title, Director, ReleaseYear)
VALUES (1, 'Inception', 'Christopher Nolan', 2010);

INSERT INTO FavoriteMovies (MovieID, Title, Director, ReleaseYear)
VALUES (2, 'The Matrix', 'Wachowskis', 1999);

INSERT INTO FavoriteMovies (MovieID, Title, Director, ReleaseYear)
VALUES (3, 'Parasite', 'Bong Joon Ho', 2019);

-- Command 3: SELECT
-- This command retrieves data from your table. It's how you view your records.

-- Let's select all columns (*) from our table to see the data.
SELECT * from favoritemovies;

UPDATE FavoriteMovies
SET
   Title = 'Superman',
   Director = 'Richard Donner',
   ReleaseYear = 1978
WHERE
   MovieID = 3;

SELECT * FROM favoritemovies;

-- Command 5: DELETE
-- This command removes a record. Let's now remove 'The Matrix' from our list.
DELETE FROM FavoriteMovies
WHERE MovieID = 2;

SELECT * FROM FavoriteMovies;

SELECT title, releaseyear from Favoritemovies;

-- Find all movies directed by Christopher Nolan
SELECT * FROM FavoriteMovies WHERE Director = 'Christopher Nolan';

-- Find all movies released before the year 2000
SELECT * FROM FavoriteMovies WHERE ReleaseYear < 2000;

SELECT * FROM Favoritemovies;

ALTER TABLE Favoritemovies
ADD language VARCHAR(50);

UPDATE favoritemovies
set language = 'english'
WHERE MovieID = 3;

UPDATE favoritemovies
set language = 'english'
WHERE MovieID = 1;

SELECT * FROM favoritemovies;

INSERT INTO favoritemovies (movieid,title,director,releaseyear,language)
values
(4 ,'Ra one', 'Anubhav Sinha', 2011, 'hindi');

SELECT * FROM favoritemovies;

ALTER TABLE favoritemovies
ADD ratings INT;

UPDATE favoritemovies
set ratings = 4
WHERE MovieID = 3;

UPDATE favoritemovies
set ratings = 3
WHERE MovieID = 1;

UPDATE favoritemovies
set ratings = 5
WHERE MovieID = 4;

SELECT * FROM favoritemovies;

ALTER TABLE favoritemovies
DROP column releaseyear;

SELECT * FROM favoritemovies;

ALTER TABLE favoritemovies ALTER COLUMN LANGUAGE TYPE VARCHAR(500);

ALTER TABLE FavoriteMovies RENAME COLUMN Director TO Filmmaker;

SELECT * FROM favoritemovies;
