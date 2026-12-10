-- Deterministic seed for the spec 062 PITR scenario.
-- Creates an EMPTY table only. The ordering that makes PITR meaningful is driven by
-- the scenario, not by this file (research Decision 7):
--   1. base backup is taken first, with this table empty
--   2. INSERT row 'A'
--   3. capture a UTC timestamp T
--   4. INSERT row 'B'
--   5. archive the WAL covering both writes
--   6. restore with restore_mode: pitr, pitr_timestamp: T
-- Expected after the restore: 'A' present, 'B' absent.
DROP TABLE IF EXISTS e2e_pitr_probe;
CREATE TABLE e2e_pitr_probe (
  marker     text        PRIMARY KEY,
  written_at timestamptz NOT NULL DEFAULT clock_timestamp()
);
