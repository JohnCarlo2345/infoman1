# Lecture Documentation

## 1. Final Design & Normalization Rationale
My database consists of **three related tables**: `customers`, `orders`, and `order_items`.

### Functional Dependency
`customer_id → customer_name, customer_email, customer_address`
A customer ID uniquely determines all other customer attributes.

### Normalization
- **1NF:** All fields are atomic; no multi‑valued columns.
- **2NF:** Every non‑key attribute fully depends on the whole primary key.
- **3NF:** No transitive dependencies; non‑key attributes do not depend on other non‑key attributes.

### Deletion Policy
When a customer is deleted, related orders are set to `ON DELETE SET NULL` so order records are not completely lost.

## 2. Report & View Interpretation
I created a JOIN‑based SQL view named `customer_order_summary` that joins `customers`, `orders`, and `order_items`.
This view calculates the total amount each customer has spent.
When I change an item quantity inside the `order_items` table and re‑run the view, the total automatically updates, proving the view dynamically reflects base‑data changes.

## 3. ACID, Transaction & Concurrency Explanation
### Successful Workflow
My application transaction creates a new order AND inserts multiple order items in one atomic operation. Both records are saved successfully.

### Controlled Failure / Full Rollback
I deliberately inserted an invalid value on the second write after the first record was already inserted. Because the whole operation is wrapped inside a transaction, **none of the changes were saved**. This proves atomicity.

### SAVEPOINT / Partial Rollback
I used a SQL `SAVEPOINT` so that I can roll back only part of a transaction instead of undoing everything. This is different from a full rollback, which undoes the entire transaction.

## 4. Privilege, Integration & Recovery
I created two separate MySQL user accounts:
1. **Application runtime user:** Has INSERT, UPDATE, DELETE, SELECT only on the required tables (least privilege)
2. **Read‑only report user:** Can only SELECT; cannot write, update, or delete anything.

Database recovery is done by re‑running the schema, seed, and view SQL files from a clean disposable database.

## 5. Individual Contribution & Bug Diagnosis
### My Contribution
I designed the ERD, wrote the normalized MySQL schema, implemented the transaction logic including savepoints, created the JOIN report view, and set up the restricted MySQL user accounts.

### Fixed Defect
**Original Bug:** When creating an order with multiple items, if one item failed, the previous items were still saved to the database (partial save).
**Diagnosis:** I forgot to wrap the multiple database writes inside a single transaction block.
**Fix:** I enclosed all related inserts inside `START TRANSACTION` and `COMMIT` / `ROLLBACK`.
