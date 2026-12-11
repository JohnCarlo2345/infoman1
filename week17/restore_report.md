# INFOMAN1 Week17 Restore Report

## Source & Target
- **Source Database**: `item_db_source`
- **Target Restore Database**: `item_db_restore_check`
- **Tool**: mysqldump / mysql client

## Backup Command (secrets omitted)

ysqldump -u backup_user -p --single-transaction --no-tablespaces item_db_source > backup.sql


## Restore Command (secrets omitted)
```

mysql -u restore_user -p item_db_restore_check < backup.sql

```

## Verification Checks After Restore
1. Table counts match source
2. Seed fictional rows are present
3. `vw_item_summary` report view returns correct data
4. Foreign key constraints are intact
5. Spring Boot application successfully connects to the restored database
6. CRUD workflows work normally

## Important
MySQL user account grants are **NOT restored** by the dump. The DBA must manually recreate the restricted runtime user on every new target