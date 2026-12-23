
-- Module 8 Assignment
-- SQL for Data Modeling and Visualization


-- Step 1: Database Setup

USE mavenmovies_assignment;

-- Display all tables available in the database
SHOW TABLES;


-- Step 2: SELECT Query

-- Display all records from the film table
SELECT *
FROM film;

-- Display only three selected columns from the film table
SELECT film_id, title, rental_rate
FROM film;


-- Step 3: Filter Data Using WHERE

-- Find records where a selected column equals a specific value
SELECT *
FROM film
WHERE rating = 'PG';

-- Find records where a numeric column is greater than a specific value
SELECT *
FROM film
WHERE rental_rate > 2.99;

-- Find records where a numeric column is between two specific values
SELECT *
FROM film
WHERE rental_rate BETWEEN 2.99 AND 4.99;


-- Step 4: Filter Data Using Multiple Conditions

-- Filter records using two conditions with the AND operator
SELECT *
FROM film
WHERE rating = 'PG'
AND rental_rate > 2.99;


-- Step 5: Sort Data Using ORDER BY

-- Sort a numeric column from highest to lowest
SELECT film_id, title, rental_rate
FROM film
ORDER BY rental_rate DESC;

-- Sort a text column alphabetically from A to Z
SELECT film_id, title, rental_rate
FROM film
ORDER BY title ASC;


-- Step 6: Combined SQL Query

-- Display selected columns, filter using two conditions,
-- and sort from highest to lowest based on a numeric column
SELECT film_id, title, rating, rental_rate
FROM film
WHERE rating = 'PG'
AND rental_rate > 2.99
ORDER BY rental_rate DESC;


