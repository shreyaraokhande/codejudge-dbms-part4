-- =====================================================
-- SAFE UPDATE OPERATIONS
-- =====================================================

-- SAFE UPDATE 1
-- Correct invalid email values

SELECT *
FROM students
WHERE email NOT LIKE '%@%';

UPDATE students
SET email = 'unknown@student.com'
WHERE email NOT LIKE '%@%';

SELECT *
FROM students
WHERE email = 'unknown@student.com';

-- Explanation:
-- WHERE clause ensures only invalid emails are updated.



-- SAFE UPDATE 2
-- Fix negative submission scores

SELECT *
FROM submissions
WHERE score < 0;

UPDATE submissions
SET score = 0
WHERE score < 0;

SELECT *
FROM submissions
WHERE score = 0;

-- Explanation:
-- Only rows with negative scores are corrected.



-- SAFE UPDATE 3
-- Correct invalid difficulty values

SELECT *
FROM problems
WHERE difficulty NOT IN ('Easy', 'Medium', 'Hard');

UPDATE problems
SET difficulty = 'Medium'
WHERE difficulty NOT IN ('Easy', 'Medium', 'Hard');

SELECT *
FROM problems
WHERE difficulty = 'Medium';

-- Explanation:
-- Invalid difficulty values are standardized safely.



-- SAFE UPDATE 4
-- Update operation request workflow status

SELECT *
FROM operation_requests
WHERE status = 'pending_validation';

UPDATE operation_requests
SET status = 'validated'
WHERE status = 'pending_validation';

SELECT *
FROM operation_requests
WHERE status = 'validated';

-- Explanation:
-- Only records pending validation are modified.
