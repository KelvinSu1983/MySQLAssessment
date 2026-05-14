DROP DATABASE IF EXISTS userprogressdb;
USE userprogressdb;

-- 1. Analyse the data
-- Hint: use a SELECT statement via a JOIN to sample the data
-- ****************************************************************
SELECT u.*, p.learn_cpp, p.learn_html, p.learn_java, p.learn_javascript, p.learn_sql 
FROM users u
JOIN progress p
ON u.user_id = p.user_id
ORDER BY u.email_domain;

-- 2. What are the Top 25 schools (.edu domains)?
-- Hint: use an aggregate function to COUNT() schools with most students
-- ****************************************************************

SELECT COUNT(email_domain) AS "Number of students", email_domain
FROM users
GROUP BY email_domain
ORDER BY `Number of students` DESC
LIMIT 25;

-- 3. How many .edu learners are located in New York?
-- Hint: use an aggregate function to COUNT() students in New York
-- ****************************************************************

 SELECT COUNT(user_id) AS "Number of students", city
 FROM users
 WHERE city = "new york"
 GROUP by city;		-- thought this line redundant but learnt it's necessary practice for other SQL languages

-- 4. The mobile_app column contains either mobile-user or NULL. 
-- How many of these learners are using the mobile app?
-- Hint: COUNT()...WHERE...IN()...GROUP BY...
-- Hint: Alternate answers are accepted.
-- ****************************************************************
 SELECT COUNT(*) AS "Number of students", mobile_app
 FROM users
 WHERE mobile_app IN ('mobile-user')		-- wanted to use mobile_app = "mobile-user" but learnt 
 GROUP by mobile_app;

-- 5. Query for the sign up counts for each hour.
-- Hint: https://dev.mysql.com/doc/refman/5.7/en/date-and-time-functions.html#function_date-format 
-- ****************************************************************
SELECT COUNT(sign_up_at), DATE_FORMAT(sign_up_at, '%H') as "Hour" 
FROM users
GROUP BY DATE_FORMAT(sign_up_at, '%H')
ORDER BY COUNT(user_id) DESC;


-- 6. What courses are the New Yorker Students taking?
-- Hint: SUM(CASE WHEN learn_cpp NOT IN('') THEN 1 ELSE 0 END) AS "New Yorker learners taking C++"
-- ****************************************************************
SELECT 
SUM(CASE WHEN learn_cpp NOT IN('') THEN 1 ELSE 0 END) AS "New Yorker learners taking C++",
SUM(CASE WHEN learn_sql NOT IN('') THEN 1 ELSE 0 END) AS "New Yorker learners taking SQL",		-- used IS NOT NULL instead of NOT IN ('') and NUrealized  all 'NULL' fields in DB are empty strings, making IS NOT NULL method invalid
SUM(CASE WHEN learn_html NOT IN('') THEN 1 ELSE 0 END) AS "New Yorker learners taking HTML",
SUM(CASE WHEN learn_javascript NOT IN('') THEN 1 ELSE 0 END) AS "New Yorker learners taking JS",
SUM(CASE WHEN learn_java NOT IN('') THEN 1 ELSE 0 END) AS "New Yorker learners taking JAVA"
FROM progress
JOIN users ON progress.user_id = users.user_id
WHERE users.city = "New York";

-- 7. What courses are the Chicago Students taking?
-- Hint: SUM(CASE WHEN learn_cpp NOT IN('') THEN 1 ELSE 0 END) AS "Chicago learners taking C++"
-- ****************************************************************
SELECT 
SUM(CASE WHEN learn_cpp NOT IN('') THEN 1 ELSE 0 END) AS "Chicago students taking C++",
SUM(CASE WHEN learn_sql NOT IN('') THEN 1 ELSE 0 END) AS "Chicago students taking SQL",
SUM(CASE WHEN learn_html NOT IN('') THEN 1 ELSE 0 END) AS "Chicago students taking HTML",
SUM(CASE WHEN learn_javascript NOT IN('') THEN 1 ELSE 0 END) AS "Chicago students taking JS",
SUM(CASE WHEN learn_java NOT IN('') THEN 1 ELSE 0 END) AS "Chicago students taking JAVA"
FROM progress
JOIN users ON progress.user_id = users.user_id
WHERE users.city = "Chicago";