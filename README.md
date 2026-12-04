# legacy-data-migration-dbt
Portfolio project: legacy data migration with dbt and SQL Server.

## Assumptions
| ID | Assumption | Status |
|----|------------|--------|
| A1 | Accepted admin roles are `ADMIN` and `OPERATOR` | To be confirmed with the client |
| A2 | Each order has at most one shipment | To be confirmed with the client|
| A3 | Ambiguous dates are interpreted as `DD/MM/YYYY` | To be confirmed with the client |

## Decisions
| ID | Decision | Rationale |
|----|----------|-----------|
| D1 | `session` table is out of scope | Transient data: tokens are secrets |
| D2 | Passwords are replaced with fake values | Public repository, no real credentials |
| D3 | Unknown roles are mapped to `OPERATOR` and flagged | Least privilege principle |
| D4 | Negative stock is set to 0 and flagged; original value kept for audit | Traceability |
| D5 | Placeholder customer for orphan orders | Order history traceability |
| D6 | Orders are atomic: if any order line is rejected, the whole order is rejected | Avoid partially migrated orders |
| D7 | Order totals are loaded as-is; mismatches with order lines are flagged | Preserve source data while making inconsistencies visible |
| D8 | Unreadable dates are set to NULL, flagged, and the original value is kept for audit | Typed target column; no data loss |
| D9 | Customers with duplicate emails (case-insensitive) are merged: the lowest `id` survives, orders are reassigned and the merge is logged | SQL Server default collation is case-insensitive; avoid orphan orders |
| D10 | Target column types are sized on profiled data: text lengths from observed max, `DECIMAL(10,2)` for amounts, `INT` for all keys | Legacy types were not enforced by SQLite |