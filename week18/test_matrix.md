# Test Matrix

## ✅ Positive Tests
1. Create new customer
2. Read / list all customers
3. Update customer information
4. Delete customer
5. Create new order with multiple items (atomic success)
6. Execute the JOIN report view and verify output

## ❌ Negative Tests
1. Insert duplicate primary key
2. Insert invalid foreign key
3. Deliberately trigger transaction failure to test full rollback
4. Test read‑only user attempting an INSERT (must be denied)
5. Test SAVEPOINT partial rollback
