-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

WITH first_scores AS (
    SELECT
        subject,
        score AS first_score
    FROM daily_quiz_scores d1
    WHERE quiz_date = (
        SELECT MIN(quiz_date)
        FROM daily_quiz_scores d2
        WHERE d2.subject = d1.subject
    )
),
last_scores AS (
    SELECT
        subject,
        score AS last_score
    FROM daily_quiz_scores d1
    WHERE quiz_date = (
        SELECT MAX(quiz_date)
        FROM daily_quiz_scores d2
        WHERE d2.subject = d1.subject
    )
)
SELECT
    f.subject,
    f.first_score,
    l.last_score
FROM first_scores f
JOIN last_scores l
    ON f.subject = l.subject;
