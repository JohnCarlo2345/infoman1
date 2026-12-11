# INFOMAN1 Week17 Lecture

## Release & Architecture Rationale
The database and WEBDEV2 application share exactly the same schema revision. The Spring Boot application never uses the MySQL root account. The runtime application user is restricted to only SELECT, INSERT, UPDATE, and DELETE. It has no ALTER or DROP privileges.

Data flow:
1. Browser sends request → Spring Boot controller
2. Service layer enforces business rules and transaction boundaries
3. Repository/JPA communicates with MySQL
4. MySQL enforces constraints, foreign keys, and views

## Backup & Restore Consistency
We use `mysqldump --single-transaction` to get a consistent InnoDB snapshot. The backup is restored into a completely separate, empty target database. We never restore over the original working database. After restore, we manually verify row counts, constraints, and report/view output before connecting the application to the restored database.

## Schema & Account Portability
View DEFINER ownership is a portability risk. The DBA/maintainer must recreate restricted application user grants manually after restore because a normal database dump **does not recreate MySQL account privileges**. Secrets are always stored in environment variables and are never hard‑coded inside SQL files or committed to Git.

## One UAT Finding
During the clean restore rehearsal, I discovered that the application could not connect after restore because I forgot to recreate the restricted MySQL application user on the new target database.
**Fix**: Added manual privilege provisioning as a required step in the setup guide.
