# legacy-data-migration-dbt
Portfolio project: legacy data migration with dbt and SQL Server.

## Assumptions
| ID | Assumption | Status |
|----|------------|--------|
| A1 | Accepted admin roles are `ADMIN` and `OPERATOR` | To be confirmed with the client |
| A2 | Each order has at most one shipment | To be confirmed with the client|

## Decisions
| ID | Decision | Status |
| D1 | `session` table is out of scope | Transient data: tokens are secrets |
| D2 | Passwords are replaced with fake values | Public repository, no real credentials |
| D3 | Unknown roles are mapped to `OPERATOR` and flagged | Least privilege principle |
| D4 | Negative stock is set to 0 and flagged; original value kept for audit | Traceability |