-- =====================================================
-- SAFE DELETE OPERATIONS
-- =====================================================

-- SAFE DELETE 1
-- Remove invalid staging submission records

SELECT *
FROM staging_submissions
WHERE score < 0;

DELETE FROM staging_submissions
WHERE score < 0;

SELECT *
FROM staging_submissions
WHERE score < 0;

-- Explanation:
-- Only invalid staging records with negative scores are removed.



-- SAFE DELETE 2
-- Remove duplicate student staging records

SELECT *
FROM duplicate_students
WHERE student_id IS NULL;

DELETE FROM duplicate_students
WHERE student_id IS NULL;

SELECT *
FROM duplicate_students
WHERE student_id IS NULL;

-- Explanation:
-- WHERE clause ensures only incomplete duplicate rows are deleted.
