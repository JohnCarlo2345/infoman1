# Defects & Fixes — INFOMAN1 Week 16

## Defect 1: Partial Write Persisted on Transaction Failure

**Symptom:**
When the second operation in a transaction failed, the first insert was still visible in the database. Application returned an error message but did not roll back the database changes.

**Reproduction Steps:**
1. Start transaction
2. Insert new category (succeeds)
3. Insert duplicate category (fails due to unique constraint)
4. Check database — first category still exists

**Expected Behavior:**
If any operation fails, ALL changes in that transaction should be undone.

**Root Cause:**
Application code caught the exception but did not call `ROLLBACK` on the database connection. The connection was closed or returned to pool without clearing the uncommitted write.

**Fix:**
- **File:** `TransactionService.java` (or equivalent handler)
- **Change:** Added explicit rollback in the exception handler block
```java
// Before:
catch (SQLException e) {
    return "Error: " + e.getMessage();
}

// After:
catch (SQLException e) {
    connection.rollback();
    return "Error: " + e.getMessage();
}
