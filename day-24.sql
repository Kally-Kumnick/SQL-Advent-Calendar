-- SQL Advent Calendar - Day 24
-- Title: New Year Goals - User Type Analysis
-- Difficulty: hard
--
-- Question:
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--

-- Table Schema:
-- Table: user_goals
--   user_id: INT
--   user_type: VARCHAR
--   goal_id: INT
--   goal_status: VARCHAR
--

-- My Solution:

with goal_counts AS (
  select *, count(CASE WHEN goal_status = 'Completed' then 1 END) AS num_completed
  from user_goals
  group by user_id, user_type) 
select user_type, AVG(num_completed) as average_completed_goals
from goal_counts 
group by user_type
