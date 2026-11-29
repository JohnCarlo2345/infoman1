# INFOMAN1 Week 15 — Checkpoint

## Configuration
- **Database:** infoman1_canteen
- **Report Table:** item_availability
- **Runtime Credentials:** Stored in environment variables — NOT hardcoded
- **Schema Owner:** Root/admin — maintains tables separately
- **App Connection:** Uses capstone_app@localhost — NOT root

## Evidence Summary
| Identity                       | Operation                   | Expected      | Actual        | Status      |
|--------------------------------|-----------------------------|---------------|---------------|-------------|
| capstone_app                   | SELECT/INSERT/UPDATE/DELETE | Success       | Rows affected | ✅ Pass    |
| capstone_app                   | CREATE TABLE                | Access denied | ERROR 1142    | ✅ Denied  |
| capstone_report                | SELECT item_availability    | Returns data  | Rows shown    | ✅ Pass    |
| capstone_report                | INSERT                      | Access denied | ERROR 1142    | ✅ Denied  |
| capstone_report (after REVOKE) | SELECT                      | Access denied | ERROR 1142    | ✅ Revoked |
| capstone_report (after GRANT)  | SELECT                      | Returns data  | Rows shown    | ✅ Restored|
