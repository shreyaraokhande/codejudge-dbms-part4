-- =====================================================
-- TRANSACTION SCENARIOS
-- =====================================================

-- TRANSACTION 1
-- Insert a new submission safely

START TRANSACTION;

INSERT INTO submissions (submission_id, student_id, score)
VALUES (1001, 1, 90);

COMMIT;

-- Expected Result:
-- New submission record is permanently saved.



-- TRANSACTION 2
-- Incorrect update followed by rollback

START TRANSACTION;

UPDATE submissions
SET score = -50
WHERE submission_id = 1001;

ROLLBACK;

-- Expected Result:
-- Invalid score update is cancelled and original data remains unchanged.



-- TRANSACTION 3
-- SAVEPOINT example with partial rollback

START TRANSACTION;

UPDATE submissions
SET score = 95
WHERE submission_id = 1001;

SAVEPOINT score_updated;

UPDATE submissions
SET score = -100
WHERE submission_id = 1001;

ROLLBACK TO score_updated;

COMMIT;

-- Expected Result:
-- Safe score update remains,
-- invalid update is rolled back.



-- TRANSACTION 4
-- Course enrollment creation with validation

START TRANSACTION;

INSERT INTO enrollments (enrollment_id, student_id, course_id)
VALUES (501, 1, 101);

COMMIT;

-- Expected Result:
-- Enrollment is added successfully.



-- TRANSACTION 5
-- Regrade request processing

START TRANSACTION;

UPDATE regrade_requests
SET status = 'resolved'
WHERE request_id = 10;

UPDATE submissions
SET score = score + 5
WHERE submission_id = 1001;

COMMIT;

-- Expected Result:
-- Regrade request is resolved and score updated safely.
