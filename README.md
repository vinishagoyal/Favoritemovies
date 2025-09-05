# Supabase Practice - September 5, 2025

This repository contains SQL commands practiced with Supabase on September 5, 2025.

## Database Operations Practiced

### 1. CREATE TABLE
Creating a new table in our database called 'FavoriteMovies'.

```sql
CREATE TABLE FavoriteMovies (
   MovieID INT PRIMARY KEY,
   Title VARCHAR(255),
   Director VARCHAR(255),
   ReleaseYear INT
);
```

### 2. INSERT INTO
Adding new rows of data into our table with three favorite movies.

```sql
INSERT INTO FavoriteMovies (MovieID, Title, Director, ReleaseYear)
VALUES (1, 'Inception', 'Christopher Nolan', 2010);

INSERT INTO FavoriteMovies (MovieID, Title, Director, ReleaseYear)
VALUES (2, 'The Matrix', 'Wachowskis', 1999);

INSERT INTO FavoriteMovies (MovieID, Title, Director, ReleaseYear)
VALUES (3, 'Parasite', 'Bong Joon Ho', 2019);
```

### 3. SELECT
Retrieving data from the table to view records.

```sql
-- Select all columns from our table to see the data
SELECT * from favoritemovies;

-- Select specific columns
SELECT title, releaseyear from Favoritemovies;

-- Find all movies directed by Christopher Nolan
SELECT * FROM FavoriteMovies WHERE Director = 'Christopher Nolan';

-- Find all movies released before the year 2000
SELECT * FROM FavoriteMovies WHERE ReleaseYear < 2000;
```

### 4. UPDATE
Modifying existing records in the table.

```sql
UPDATE FavoriteMovies
SET
   Title = 'Superman',
   Director = 'Richard Donner',
   ReleaseYear = 1978
WHERE
   MovieID = 3;
```

### 5. DELETE
Removing records from the table.

```sql
-- Remove 'The Matrix' from our list
DELETE FROM FavoriteMovies
WHERE MovieID = 2;
```

### 6. ALTER TABLE
Modifying the table structure by adding, dropping, and changing columns.

```sql
-- Add a language column
ALTER TABLE Favoritemovies
ADD language VARCHAR(50);

-- Add a ratings column
ALTER TABLE favoritemovies
ADD ratings INT;

-- Drop the releaseyear column
ALTER TABLE favoritemovies
DROP column releaseyear;

-- Change the language column type
ALTER TABLE favoritemovies ALTER COLUMN LANGUAGE TYPE VARCHAR(500);

-- Rename the Director column to Filmmaker
ALTER TABLE FavoriteMovies RENAME COLUMN Director TO Filmmaker;
```

### 7. Additional INSERT
Adding more data after modifying the table structure.

```sql
INSERT INTO favoritemovies (movieid,title,director,releaseyear,language)
values
(4 ,'Ra one', 'Anubhav Sinha', 2011, 'hindi');
```

### 8. Additional UPDATE
Updating records after adding new columns.

```sql
-- Update language for existing movies
UPDATE favoritemovies
set language = 'english'
WHERE MovieID = 3;

UPDATE favoritemovies
set language = 'english'
WHERE MovieID = 1;

-- Update ratings for existing movies
UPDATE favoritemovies
set ratings = 4
WHERE MovieID = 3;

UPDATE favoritemovies
set ratings = 3
WHERE MovieID = 1;

UPDATE favoritemovies
set ratings = 5
WHERE MovieID = 4;
```

### 9. Final SELECT
Viewing the final state of the table after all modifications.

```sql
SELECT * FROM favoritemovies;
