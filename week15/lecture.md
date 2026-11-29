# INFOMAN1 Week 15 — Least Privilege

## Permission Matrix
|Identity         | Host      | SELECT | INSERT | UPDATE | DELETE | CREATE/ALTER/DROP | Purpose                  |
|-----------------|-----------|--------|--------|--------|--------|-------------------|--------------------------|
|capstone_app     | localhost | ✅     | ✅    | ✅     | ✅    | ❌                | App data operations only |
|capstone_report  | localhost | ✅     | ❌    | ❌     | ❌    | ❌                | Read reports only        |
|Maintainer/Root  | localhost | ✅     | ✅    | ✅     | ✅    | ✅                | Schema management        |

## Database Identity vs Application User
- **Application End User** - person who logs into your app (handled by your app's login system)
- **Database Runtime Account** - `capstone_app@localhost` — what the backend uses internally to talk to MySQL
- **Report Account** - `capstone_report@localhost` — read-only for viewing data

> People authenticate to the application; the application authenticates to MySQL. These are two separate systems.

## Rationale — Least Privilege
- Give **only** the permissions needed — nothing extra
- Restrict to `@'localhost'` - NOT `@'%'` - limits where connections can come from
- If the app is compromised, damage is limited because the account cannot alter schema

## View Security
- **Definer security** - view runs with the permissions of who created it; good for exposing safe columns without giving broad table access
- **Invoker security** - view runs with the caller's permissions; user needs direct table access anyway

## Real Issue Diagnosis
**Symptom:** Application failed at startup - JPA tried ALTER TABLE but got "command denied"
**Root Cause:** Runtime account was missing DDL privileges; or `spring.jpa.hibernate.ddl-auto` was set to `update` instead of `validate`
**Fix:** Set `ddl-auto=validate` - let a separate migration script/maintainer account handle schema changes
