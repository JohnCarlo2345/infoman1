# INFOMAN1 Week17 Setup & Handoff Guide

## Prerequisites
- MySQL Server
- Java 17
- Spring Boot WEBDEV2 application

## Clean Installation Execution Order
1. DBA manually creates the database
2. Run `schema.sql`
3. Run `views.sql`
4. DBA runs `access_control.sql` to create the restricted application user
5. Run `seed.sql` to insert fictional test data
6. Configure environment variables for database connection
7. Start the Spring Boot application
8. Perform smoke test

## Environment Variables (SECRETS ARE NEVER COMMITTED)

SPRING_DATASOURCE_URL=jdbc:mysql://[localhost:3306/item_db](https://localhost:3306/item_db)
SPRING_DATASOURCE_USERNAME=restricted_app_user
SPRING_DATASOURCE_PASSWORD=PLACEHOLDER_SECRET

## Backup Command
```

mysqldump -u backup_user -p --single-transaction --no-tablespaces item_db > backup.sql

```

## Safe Restore Steps
1. Create a brand‑new empty target database
2. Restore `backup.sql` into the new target
3. DBA must manually recreate restricted application user privileges on the new database
4. Verify row counts, constraints, and view output
5. Point the application to the restored target and run workflow smoke test

## Troubleshooting
- Application cannot connect after restore → restricted MySQL user was not recreated
- View returns wrong results → verify DEFINER portability
