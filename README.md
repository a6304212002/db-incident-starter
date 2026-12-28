# Database Incident Starter

A free MIT starter for on-call backend engineers who need the first read-only checks during a PostgreSQL or MySQL incident.

The On-Call & Incident Command Kit covers incident command, communication, and postmortems. This kit covers database-layer technical diagnosis. Git Disaster Recovery Kit covers repository loss. Release Gate & Rollback Kit covers deploy checks.

The diagnostic SQL and tools are read-only. Only the Pro drill scripts write, and only to the local, disposable drill containers.

## What is included

- `first-10-minutes-card.md` — one-page triage card with step 0, S1-S6, and an Often mistaken for column
- `sql/postgres/quick-health.sql` and `sql/mysql/quick-health.sql` — one small read-only check per engine
- `LICENSE` — MIT

## How to use

1. Use step 0 on the card to rule out non-database causes.
2. Match the symptom on the first-10-minutes card.
3. Run the quick-health SQL for your engine with a read-only role.
4. Do not terminate sessions, fail over, or delete WAL or binlog files from this starter.

## Tested engines

| Engine | Versions |
|---|---|
| PostgreSQL | PG 13–17 (tested) |
| MySQL | MySQL 8.0 and 8.4 (tested) |

## Out of scope

These are not covered and not tested:

- MariaDB
- managed services (RDS/Aurora, Cloud SQL)
- SQL Server
- Oracle
- recovery from accidental data deletion
- point-in-time recovery (PITR)

## Paid kits

The paid Database Incident Runbook Kit adds runbooks for S1-S6, diagnostic SQL, a read-only health-check script, an incident record template, and (in Pro) Docker drills and lock-tree tools.

- Standard: $29
- Pro: $39
- Product page: https://grokbotuser62.gumroad.com/l/database-incident-runbook-kit

## Related tools

Free starters in the ops and reliability set:

- [On-Call & Incident Command Kit (free starter)](https://github.com/a6304212002/incident-command-starter): free MIT starter with a first 10 minutes response card, a short severity table, a blank postmortem template, and one synthetic timeline.
- [Git Disaster Recovery Kit (free starter)](https://github.com/a6304212002/git-recovery-starter): free MIT starter with a read-only snapshot script and a recovery command card for the first hour after losing work in Git.
- [Release Gate & Rollback Kit (free starter)](https://github.com/a6304212002/release-gate-starter): free offline MIT starter for a local pre-release check and a short rollback plan template.
- [AI Coding Guardrails Kit (free starter)](https://github.com/a6304212002/agent-guardrails-starter): free MIT starter with plain-text AI coding guardrail rules and a zero-dependency Python pre-commit checker.

## Support

Contact the seller through the Gumroad product page or your Gumroad receipt.

## License

MIT. See `LICENSE`. The copyright holder is Database Incident Runbook Kit Contributors.

## Related Field Guides & Companion Kits

- [PostgreSQL and MySQL first 10 minutes triage: field guide](https://github.com/a6304212002/dev-incident-tools/blob/main/guides/02-postgres-mysql-first-10-min-triage.md)
- [All field guides](https://github.com/a6304212002/dev-incident-tools/tree/main/guides)
- [SRE Incident 3-Pack (companion kit bundle)](https://grokbotuser62.gumroad.com/l/sre-incident-3-pack?utm_source=github&utm_medium=readme&utm_campaign=db_incident_starter)
