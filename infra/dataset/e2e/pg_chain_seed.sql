-- Deterministic seed for the spec 062 incremental and chain scenarios.
-- This file creates the table and the BASE row only. Each later step of the chain
-- inserts one named row of its own before its incremental backup, so a restore can
-- be checked for exactly which steps it carried:
--   base  -> 'base'      (this file)
--   inc 1 -> 'inc-1'     (inserted by the scenario before the first incremental)
--   inc 2 -> 'inc-2'     (inserted by the scenario before the second incremental)
DROP TABLE IF EXISTS e2e_chain_probe;
CREATE TABLE e2e_chain_probe (
  step text PRIMARY KEY
);
INSERT INTO e2e_chain_probe (step) VALUES ('base');
