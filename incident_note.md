# Database Reliability Incident Note

# Incident Overview

A developer accidentally executed a large UPDATE query on the students table without using a WHERE clause.

The query unintentionally modified email values for all student records in the database.

---

# Example of Problematic Query

```sql
UPDATE students
SET email = 'unknown@student.com';
```

Issue:
- every student email was overwritten
- valid records were corrupted
- original values were lost

---

# Impact Analysis

The incident caused:

- corruption of student contact information
- loss of valid email mappings
- reporting inconsistencies
- authentication and notification failures

Potential risks included:
- login failures
- incorrect communication
- broken analytics reports

---

# Detection Method

The issue was detected using:

- sudden spike in updated row counts
- audit log review
- unexpected duplicate email reports
- transaction monitoring

---

# Recovery Strategy

## Immediate Actions

1. Stop additional write operations
2. Identify affected tables
3. Review transaction logs
4. Roll back uncommitted changes if possible

---

## Data Restoration

Recovery methods included:

- restoring from database backup
- replaying transaction logs
- recovering previous email mappings from audit history

---

# Preventive Measures

To prevent similar incidents:

- always use WHERE clauses
- run SELECT queries before UPDATE/DELETE
- test modifications in staging tables first
- enable transaction logging
- use role-based permissions
- require approval for mass updates

---

# Safe Query Example

```sql
UPDATE students
SET email = 'unknown@student.com'
WHERE email IS NULL;
```

This safely limits updates to intended rows only.

---

# Final Conclusion

The incident demonstrates the importance of:

- transaction safety
- query validation
- backup strategies
- controlled update operations
- database auditing

Following safe SQL practices significantly reduces the risk of accidental large-scale data corruption.
