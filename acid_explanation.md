# ACID Properties Explanation

## Overview

ACID properties ensure reliable and safe database transaction execution.

ACID stands for:

- Atomicity
- Consistency
- Isolation
- Durability

These properties help maintain integrity even during failures or concurrent operations.

---

# 1. Atomicity

## Definition

Atomicity ensures that a transaction is treated as a single unit.

Either:
- all operations succeed
OR
- all operations fail

There is no partial execution.

---

## Example

```sql
START TRANSACTION;

UPDATE submissions
SET score = 95
WHERE submission_id = 1001;

UPDATE regrade_requests
SET status = 'resolved'
WHERE request_id = 10;

COMMIT;
```

If one operation fails:
- the entire transaction can be rolled back.

---

# 2. Consistency

## Definition

Consistency ensures that database rules and constraints remain valid before and after transaction execution.

The transaction should never leave the database in an invalid state.

---

## Example

Invalid negative scores should not exist:

```sql
UPDATE submissions
SET score = -100;
```

CHECK constraints or validation logic prevent invalid updates.

---

# 3. Isolation

## Definition

Isolation ensures that multiple simultaneous transactions do not interfere with each other.

Each transaction behaves independently.

---

## Example

If two users update the same submission simultaneously:
- isolation mechanisms prevent inconsistent results.

Isolation avoids:
- dirty reads
- lost updates
- inconsistent reads

---

# 4. Durability

## Definition

Durability ensures that committed changes remain permanently saved even after:
- crashes
- power failures
- system restarts

---

## Example

After COMMIT:

```sql
COMMIT;
```

the data remains stored permanently.

---

# Importance of ACID Properties

ACID properties improve:

- reliability
- integrity
- recoverability
- consistency
- transaction safety

These principles are critical in:
- production databases
- financial systems
- educational platforms
- transactional applications

---

# Final Conclusion

The ACID model ensures that the CodeJudge database system remains reliable, recoverable, and logically consistent during concurrent and high-volume operations.
