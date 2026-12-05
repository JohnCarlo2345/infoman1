# Test Matrix — F4: Verified Database Integration

Test ID: CRUD-01
Test Case: Valid Create — add new item
Expected Result: 1 row inserted; new record appears in table
Actual Result: ITM003 added successfully and visible
Pass: Yes
Evidence Screenshot: test01_create.png

Test ID: CRUD-02
Test Case: Read — list all items + single item details
Expected Result: Full list returns; single row matches ID 1
Actual Result: Both queries return correct data
Pass: Yes
Evidence Screenshot: test02_read.png

Test ID: CRUD-03
Test Case: Valid Update — change item price
Expected Result: 1 row matched and changed; new value saved
Actual Result: Price updated from 450.00 to 425.00
Pass: Yes
Evidence Screenshot: test03_update.png

Test ID: CRUD-04
Test Case: Valid Delete — remove existing item
Expected Result: Row removed; SELECT returns empty result
Actual Result: ITM003 no longer found in table
Pass: Yes
Evidence Screenshot: test04_delete.png

Test ID: CON-01
Test Case: Reject record missing required field
Expected Result: Insert blocked; error: name cannot be null
Actual Result: Operation failed — constraint enforced
Pass: Yes
Evidence Screenshot: test05_required.png

Test ID: CON-02
Test Case: Reject duplicate unique code value
Expected Result: Insert blocked; duplicate entry error message
Actual Result: Duplicate code ITM001 not allowed
Pass: Yes
Evidence Screenshot: test06_duplicate.png

Test ID: CON-03
Test Case: Reject invalid foreign key reference
Expected Result: Insert blocked; foreign key constraint error
Actual Result: Non-existent category ID 999 rejected
Pass: Yes
Evidence Screenshot: test07_fk.png

Test ID: RPT-01
Test Case: Joined report — categories with item counts
Expected Result: Electronics: 1 item, Stationery: 1 item
Actual Result: Matches manual calculation exactly
Pass: Yes
Evidence Screenshot: test08_report.png

Test ID: TXN-01
Test Case: Transaction — successful commit
Expected Result: Both category and item rows persist after commit
Actual Result: Furniture category + ITM006 saved together
Pass: Yes
Evidence Screenshot: test09_commit.png

Test ID: TXN-02
Test Case: Transaction — rollback on error
Expected Result: TempCat exists before rollback; completely gone after
Actual Result: Partial write fully undone by rollback
Pass: Yes
Evidence Screenshot: test10_rollback.png

Test ID: SEC-01
Test Case: Privilege denial — write operation blocked
Expected Result: Insert command denied error for test_reader user
Actual Result: Read-only user cannot modify data
Pass: Yes
Evidence Screenshot: test11_write_denied.png

Test ID: SEC-02
Test Case: Privilege allowed — read operation succeeds
Expected Result: Report query runs and returns correct results
Actual Result: Read-only user can view but not change data
Pass: Yes
Evidence Screenshot: test12_read_ok.png

Test ID: RPT-02
Test Case: Empty result — record not found
Expected Result: Query returns empty set, no error or broken join
Actual Result: Missing item ITM999 handled correctly
Pass: Yes
Evidence Screenshot: test13_empty.png

Test ID: PERF-01
Test Case: EXPLAIN plan and index creation
Expected Result: Query uses new index; idx_item_category created
Actual Result: Index on category_id created and available
Pass: Yes
Evidence Screenshot: test14_explain.png

Database: test_db_infoman1
Starting Seed Data: 2 categories, 2 items