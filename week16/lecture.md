# Lecture & Analysis — INFOMAN1 Week 16

## Three Meaningful Test Choices

### 1. Transaction Rollback After Failure
**Why chosen:** Atomicity is a core database requirement. If the application claims to use transactions, partial writes cannot persist after failure. This distinguishes "query ran without error" from "data integrity is actually protected." Critical because silent partial failures corrupt data without being noticed immediately.

**Requirement mapping:** CO2 — Ensure data consistency across related operations

### 2. Independent Report Verification (Manual vs SQL Count)
**Why chosen:** An application can display numbers that look reasonable but are mathematically wrong. COUNT(*) vs COUNT(column) vs COUNT(DISTINCT) produce different results on the same dataset. Verifying manually ensures the query logic matches business expectations, not just that it executes without syntax errors.

**Requirement mapping:** CO3 — Validate output correctness independently

### 3. Privilege Boundary Enforcement
**Why chosen:** Application-level hiding of buttons does not protect the database directly. If an account or connection with limited permissions can still write data, the access-control model is fundamentally broken. Testing directly against MySQL proves the constraint exists at the persistence layer, not just the UI.

**Requirement mapping:** CO2 — Enforce security and access restrictions

## Report Output Analysis

**Query:**
```sql
SELECT c.id, c.name, COUNT(i.id) AS item_count
FROM category c
LEFT JOIN item i 
  ON i.category_id = c.id 
 AND i.available = TRUE
GROUP BY c.id, c.name;
