# INFOMAN1 Week17 UAT

## 5 Acceptance Scenarios

### 1. Create / Read
- **Action**: Manager logs in and creates a new item
- **Expected**: New row persists in MySQL
- **Actual**: ✅ Success

### 2. Update
- **Action**: Manager updates an existing item name
- **Expected**: Database row is updated
- **Actual**: ✅ Success

### 3. Delete Policy
- **Action**: Manager deletes an item
- **Expected**: Row is removed
- **Actual**: ✅ Success

### 4. Report / View
- **Action**: Query `vw_item_summary`
- **Expected**: Correct item summary report
- **Actual**: ✅ Success

### 5. Atomic Workflow & Rollback
- **Action**: Execute multi‑record transaction with forced failure
- **Expected**: Zero partial changes saved
- **Actual**: ✅ Rollback works

## Tester & Date
- Tester: Student
- Date: Local rehearsal, disposable database

## Remaining Limitations
- No automated scheduled backup job
- View DEFINER must be manually checked during restore
