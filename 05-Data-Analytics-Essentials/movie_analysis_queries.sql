-- Cisco Data Analytics Essentials: Exploratory SQL Analysis (Popular Movies Dataset)

-- 1. Select top-rated movies released after 2015
SELECT title, release_year, genre, rating, revenue_millions
FROM movies
WHERE release_year >= 2015 AND rating >= 8.0
ORDER BY rating DESC;

-- 2. Average rating and total revenue per movie genre
SELECT genre,
       COUNT(*) AS total_movies,
       ROUND(AVG(rating), 2) AS avg_rating,
       SUM(revenue_millions) AS total_revenue
FROM movies
GROUP BY genre
HAVING COUNT(*) >= 5
ORDER BY total_revenue DESC;

-- 3. Join movies with director details to find top-performing directors
SELECT d.director_name,
       COUNT(m.movie_id) AS films_directed,
       ROUND(AVG(m.rating), 2) AS avg_score
FROM directors d
INNER JOIN movies m ON d.director_id = m.director_id
GROUP BY d.director_name
ORDER BY avg_score DESC
LIMIT 10;
