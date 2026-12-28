-- engine: postgres
-- min version: 13
-- privileges: pg_monitor
-- read-only: yes
SELECT count(*) AS connections,
       current_setting('max_connections')::int AS max_connections
FROM pg_stat_activity;

SELECT pid, state, now() - query_start AS runtime, left(query, 120) AS query
FROM pg_stat_activity
WHERE pid <> pg_backend_pid()
ORDER BY query_start
LIMIT 20;
