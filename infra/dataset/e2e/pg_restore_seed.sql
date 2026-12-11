-- Deterministic seed for the spec 062 restore scenarios (full, verify, remote round-trip).
-- Small on purpose: an assertion must be able to name every expected row.
-- Expected rows, as pg_query prints them for
--   SELECT id, label FROM e2e_restore_probe ORDER BY id:
--   1|alpha
--   2|bravo
--   3|charlie
DROP TABLE IF EXISTS e2e_restore_probe;
CREATE TABLE e2e_restore_probe (
  id    integer PRIMARY KEY,
  label text    NOT NULL
);
INSERT INTO e2e_restore_probe (id, label) VALUES
  (1, 'alpha'),
  (2, 'bravo'),
  (3, 'charlie');
