# First 10 minutes card

## Step 0 — Rule out non-database causes first

If the API times out while the database looks healthy, check the application before S1-S6. Compare database active sessions and query latency with application pool wait. Also check network or DNS errors, an upstream dependency, the load balancer, and an application retry storm. If database sessions and latency are normal and the pool is waiting, hand off to the On-Call kit and the application team.

## Triage

| Symptom | Scenario | Often mistaken for | First PostgreSQL query | First MySQL query |
|---|---|---|---|---|
| Too many connections | S1 | Application pool saturation. Check database connection count against pool wait. | `SELECT count(*) FROM pg_stat_activity;` | `SHOW GLOBAL STATUS LIKE 'Threads_connected';` |
| Queries hang or deadlock | S2 | A slow query. Check `pg_blocking_pids` or `sys.innodb_lock_waits`. | `SELECT pid, pg_blocking_pids(pid) FROM pg_stat_activity;` | `SELECT * FROM sys.innodb_lock_waits;` |
| Latency jump | S3 | A lock wait. Check active runtime and confirm no blocker. | `SELECT pid, now() - query_start, query FROM pg_stat_activity WHERE state = 'active';` | `SELECT id, time, info FROM information_schema.processlist WHERE command <> 'Sleep';` |
| Stale replica reads | S4 | Primary slowness. Check replica lag while primary sessions look normal. | `SELECT now() - pg_last_xact_replay_timestamp();` | `SHOW REPLICA STATUS;` |
| Writes fail or disk alarm | S5 | A slow query from IO wait. Check WAL or binlog size. | `SELECT sum(size) FROM pg_ls_waldir();` | `SHOW BINARY LOGS;` |
| ALTER or CREATE INDEX waits | S6 | A DML lock wait. Check pending DDL or metadata locks. | `SELECT * FROM pg_locks WHERE NOT granted;` | `SELECT * FROM performance_schema.metadata_locks WHERE lock_status = 'PENDING';` |

Use a read-only role. Do not terminate sessions or fail over from this card.
