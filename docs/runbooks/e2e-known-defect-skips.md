# End-to-end scenarios that detect a known defect

**Origin**: spec 062 (e2e advanced coverage), FR-014. Root cause issue #175.
**Applies to**: `scripts/e2e.sh` and `scripts/e2e-skip-allowlist.txt`.

## What this is

Some surfaces that spec 062 brought under end-to-end test are broken on `develop` by open defects.
A scenario for such a surface does not pass, and it is not quietly removed either. It runs for real,
recognises the defect by its exact signature, and records a `declared_skip` that names the issue.

Each of these skips has an entry in `scripts/e2e-skip-allowlist.txt` with the category `defect` and
the key `scripts/e2e.sh::<name>`. `check_script_skip_allowlist`, run at the end of `main()`, checks
the entries in both directions:

- a scenario skip with no allowlist entry fails the suite;
- an allowlist entry whose scenario did **not** skip fails the suite as stale.

The second rule is the point. When a defect is fixed, its signature disappears, the scenario's real
assertion runs, and the now-stale entry turns the suite red until someone removes it. A fix cannot
leave a scenario stuck as a skip, and a scenario cannot pass before its fix.

## Current entries

| Key | Issue | Signature the scenario looks for |
|---|---|---|
| `restore_pitr_data` | #148 | `missing_advanced_metadata` or `pitr_window_unavailable` on stderr |
| `restore_incremental_data` | #263, then #149 | `restore source object not found: pg-chain-e2e` on stderr (#263); after that fix, `verification handler is required` (#149) |
| `restore_verify_runs` | #149 | `verification handler is required` on stderr |
| `retention_apply_sidecars` | #159 | a deleted backup's `.manifest.json` sidecar still present |
| `validate_chain_missing_member` | #262 | `validate-chain` reports valid with the baseline artifact removed |

## When a fix lands

1. Run `make e2e`. Expect a `stale allowlist entry: scripts/e2e.sh::<name>` failure for the fixed
   defect, and check that the scenario's real assertion passed in the same run. If the real
   assertion failed instead, the fix is incomplete: the stale entry is telling you the signature
   changed, not that the behaviour is correct.
2. Delete the entry from `scripts/e2e-skip-allowlist.txt`.
3. If the scenario's signature constant (`DEFECT_148_SIGNATURE`, `DEFECT_149_SIGNATURE`) has no
   remaining user, delete it from `scripts/e2e.sh` as well.
4. Grep `website/docs/` for the issue number and update every page that describes the defect, per
   the documentation rule in `CLAUDE.md`.

## Adding a new one

Only for a defect with an open issue. Detect it by a signature specific enough that an unrelated
failure cannot match it, and fall through to a plain `fail` for any other outcome, as the existing
scenarios do. A defect skip that swallows every failure is a disabled test with extra steps.
