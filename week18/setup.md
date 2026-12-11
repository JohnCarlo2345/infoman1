# Installation, Run, Smoke‑Test & Restore Instructions

## 1. Requirements
- MySQL Server
- Your application runtime (Java / JS / PHP, etc.)

## 2. Fresh Setup
1. Create a new empty disposable database
2. Execute `schema.sql`
3. Execute `seed_data.sql`
4. Execute `views.sql`
5. Execute `privileges.sql`
6. Start the application

## 3. Smoke Test
1. Create a new customer
2. Create a new order with two items
3. Run the `customer_order_summary` view and verify the totals
4. Try inserting invalid data to confirm rejection

## 4. Safe Restore
To reset the database completely:
1. Drop the entire database
2. Repeat the fresh setup steps above
