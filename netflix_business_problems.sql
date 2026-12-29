-- =====================================================
-- Netflix Data Analysis using MySQL
-- Analyzing the data to get some insights
-- =====================================================

use netflix_db ;

-- -----------------------------------------------------
-- Q1. Movies vs TV Shows count
-- -----------------------------------------------------
select type , count(*) as total_count
from netflix 
group by type ;

-- -----------------------------------------------------
-- Q2. Most common rating for Movies and TV Shows
-- -----------------------------------------------------
select type , rating , total
from (
	select type , rating , count(*) as total,
		rank() over (partition by type order by count(*) desc ) as rnk
        from netflix 
        group by type , rating
) as t 
where rnk = 1;

-- -----------------------------------------------------
-- Q3. Movies released in a specific year (2020)
-- -----------------------------------------------------
select *
from netflix 
where type = 'movie' and release_year = 2020;

-- -----------------------------------------------------
-- Q4. Top 5 countries with the most content
-- -----------------------------------------------------
SELECT TRIM(j.item) AS country_name, COUNT(*) AS total
FROM netflix n
JOIN JSON_TABLE(
    CONCAT('[', REPLACE(JSON_QUOTE(n.country), ',', '","'), ']'),
    '$[*]' COLUMNS (item VARCHAR(255) PATH '$')
) AS j
WHERE TRIM(j.item) <> ''
GROUP BY country_name
ORDER BY total DESC
LIMIT 5;

-- -----------------------------------------------------
-- Q5. Longest movies
-- -----------------------------------------------------
select title , duration,
	    cast(substring_index(duration,' ', 1)as unsigned) as minutes
from netflix
where type = 'movie'
order by minutes desc limit 5 ; 

-- -----------------------------------------------------
-- Q6. Content added in the last 5 years
-- -----------------------------------------------------
SELECT title, type, date_added
FROM netflix
WHERE STR_TO_DATE(TRIM(date_added), '%M %e, %Y') >= (
    SELECT MAX(STR_TO_DATE(TRIM(date_added), '%M %e, %Y'))
    FROM netflix
) - INTERVAL 5 YEAR;

-- -----------------------------------------------------
-- Q7. Content by director 'Rajiv Chilaka'
-- -----------------------------------------------------
select title , type , director
from netflix 
where director = 'Rajiv Chilaka';

-- -----------------------------------------------------
-- Q8. TV Shows with more than 5 seasons
-- -----------------------------------------------------
SELECT title, duration,
       CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) AS seasons
FROM netflix
WHERE type = 'TV Show'
  AND CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) > 5 limit  5;

-- -----------------------------------------------------
-- Q9. Content count in each genre
-- -----------------------------------------------------
SELECT count(*) as total,TRIM(j.item) AS genre
FROM netflix n
JOIN JSON_TABLE(
    CONCAT('[', REPLACE(JSON_QUOTE(n.listed_in), ',', '","'), ']'),
    '$[*]' COLUMNS (item VARCHAR(255) PATH '$')
) AS j
group by genre 
order by total desc ;

-- -----------------------------------------------------
-- Q10. Average release year of Indian content
-- -----------------------------------------------------
select round(avg(release_year),1) as avg_year , count(*) as total
from netflix
where country like '%India%' ;

-- -----------------------------------------------------
-- Q11. All documentary movies
-- -----------------------------------------------------
select title , listed_in , type 
from netflix
where listed_in like '%Documentaries%' and type = 'Movie' ;

-- -----------------------------------------------------
-- Q12. Content without a director (count by type)
-- -----------------------------------------------------
select type , count(*) as total
from netflix 
where director is NULL 
group by type;

-- -----------------------------------------------------
-- Q13. Salman Khan movies in the last 15 years
-- -----------------------------------------------------
select title release_year
from netflix
where type = 'movie' 
and casts like '%salman khan%' 
and release_year >= year(curdate()) - 15;
