-- ---- netflix project 
create database netflix_db;
use netflix_db;
select * from netflix;
-- -- 15. Business Problems & Solutions

-- 1. Find the total number of movies and TV shows available on Netflix.
 select type, count(*) as total_titles
from netflix 
group by type;

-- 2. Identify the most frequently used rating for movies and TV shows.
SELECT type,
       rating,
       COUNT(*) AS rating_count
FROM netflix
GROUP BY type, rating
ORDER BY rating_count DESC;


-- 3. List all movies released in the year 2020.

SELECT title, release_year
FROM netflix
WHERE type = 'Movie'
  AND release_year = 2020;
      
-- 4. Find the top 5 countries with the highest number of Netflix titles.

SELECT country,
       COUNT(*) AS total_titles
FROM netflix
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_titles DESC
LIMIT 5;

-- 5. Identify the movie with the longest duration.

SELECT title, duration
FROM netflix
WHERE type = 'Movie'
ORDER BY CAST(REPLACE(duration, ' min', '') AS UNSIGNED) DESC
LIMIT 1;

-- 6. Retrieve titles added to Netflix in the last 5 years.
SELECT title, date_added
FROM netflix
WHERE STR_TO_DATE(date_added, '%M %d, %Y') >= DATE_SUB(CURDATE(), INTERVAL 5 YEAR);


-- 7. Find all titles directed by a given director (e.g., Rajiv Chilaka).
SELECT title, director
FROM netflix
WHERE director LIKE '%Rajiv Chilaka%';


-- 8. List TV shows that have more than 5 seasons.
SELECT title, duration
FROM netflix
WHERE type = 'TV Show'
  AND CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) > 5;


-- 9. Count the number of titles available in each genre.
SELECT listed_in AS genre,
       COUNT(*) AS total_titles
FROM netflix
GROUP BY listed_in
ORDER BY total_titles DESC;

-- 10. Analyze the number of movies and TV shows produced in India.
SELECT type,
       COUNT(*) AS total_titles
FROM netflix
WHERE country LIKE '%India%'
GROUP BY type;


-- 11. Find the rating that appears most frequently across all content.
SELECT rating,
       COUNT(*) AS total_count
FROM netflix
GROUP BY rating
ORDER BY total_count DESC
LIMIT 1;


-- 12. List all movies that belong to the Drama genre.
SELECT title, listed_in
FROM netflix
WHERE type = 'Movie'
  AND listed_in LIKE '%Drama%';


-- 13. Find content records where the director information is missing.
SELECT title
FROM netflix
WHERE director IS NULL;


-- 14. Retrieve all titles released after the year 2015.
SELECT title, release_year
FROM netflix
WHERE release_year > 2015;


-- 15. Classify content as Old (released before 2015) or New (2015 and later).
SELECT title,
       release_year,
       CASE
           WHEN release_year < 2015 THEN 'Old'
           ELSE 'New'
       END AS content_category
FROM netflix;
