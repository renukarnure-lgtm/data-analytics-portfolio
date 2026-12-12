-- ******** Netflix Content Analysis using SQL ******* -- 

Create database netflix;
use netflix;
select * from netflix_titles;

Create table Netflix_tiiles (show_id int primary key, type varchar (100), 
title varchar (200), director varchar (200),cast varchar (300), country varchar (100), 
date_added date, release-year date, rating int or varchar (200), duration time, 
lised_in varchar (500), Description varchar (1000)); 


-- ******* Export file in table instead manually insert ****** -- 
insert into (show_id, type, title, director, cast, country, date_added, release_year, rating, duration, listed_in) 
values (Added) 

SELECT * FROM netflix_titles limit 10;
 
 -- How many total titles are there? -- 
 select count(*) from netflix_titles;
 
 -- How many Movies and TV Shows? --
 select count(*), type
 from netflix_titles
 group by type;

-- What are the different ratings? -- 
select count(*), rating
from netflix_titles
group by rating;

SELECT DISTINCT rating
FROM netflix_titles;

-- What are the most common ratings?
select count(*), rating
from netflix_titles
group by rating
order by count(*) desc limit 1;


-- What is the earliest release year?
select title, release_year
from netflix_titles
order by release_year asc limit 5;

-- What is the latest release year?
 select title, release_year
from netflix_titles
order by release_year desc limit 1;

-- How many NULL values are present in important columns? --

SELECT SUM(director IS NULL) AS null_director,
    SUM(director = '') AS blank_director
FROM netflix_titles;

-- Here i found that there are no Null values rather than blank --  
-- so i did update blank to null then execute the query --  
set sql_safe_updates=0;

UPDATE netflix_titles
SET show_id = NULLIF(show_id, ''),
    type = NULLIF(type, ''),
    title = NULLIF(title, ''),
    director = NULLIF(director, ''),
    cast = NULLIF(cast, ''),
    country = NULLIF(country, ''),
    date_added = NULLIF(date_added, ''),
    rating = NULLIF(rating, ''),
    duration = NULLIF(duration, ''),
    listed_in = NULLIF(listed_in, ''),
    description = NULLIF(description, '');
    
select count(*) as Total_null
from netflix_titles
group by null;
   
  SELECT
    SUM(show_id IS NULL ) AS show_id_null,
    SUM(type IS NULL ) AS type_null,
    SUM(title IS NULL ) AS title_null,
    SUM(director IS NULL ) AS director_null,
    SUM(cast IS NULL ) AS cast_null,
    SUM(country IS NULL ) AS country_null,
    SUM(date_added IS NULL ) AS date_added_null,
    SUM(release_year IS NULL) AS release_year_null,
    SUM(rating IS NULL ) AS rating_null,
    SUM(duration IS NULL ) AS duration_null,
    SUM(listed_in IS NULL ) AS listed_in_null,
    SUM(description IS NULL) AS description_null
FROM netflix_titles;

-- Which are the top 10 countries producing the most Netflix content? 
select country, count(*)Title
from netflix_titles
group by country
order by Title desc;

-- Movies vs TV Shows by Country, For each country, how many Movies and TV Shows are available?
select country, type, count(*) as total_titles
from netflix_titles
group by country, type
order by total_titles desc;


 --  Show recent movies or shows and else old and very old 
SELECT title, release_year,
    CASE
        WHEN release_year >= 2020 THEN 'Recent'
        WHEN release_year >= 2010 THEN 'Old'
        ELSE 'Very Old'
    END AS content_category
FROM netflix_titles
order by release_year desc ;






