-- engine: mysql
-- min version: 8.0
-- privileges: PROCESS
-- read-only: yes
SHOW GLOBAL STATUS LIKE 'Threads_connected';
SHOW GLOBAL VARIABLES LIKE 'max_connections';

SELECT id, user, command, time, state, LEFT(info, 120) AS info
FROM information_schema.processlist
ORDER BY time DESC
LIMIT 20;
