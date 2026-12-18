# Decisions

| ID | Date | By | Decision | Reason | Alternative rejected |
|---|---|---|---|---|---|
| D-001 | 2026-12-17 | planner | Phase 1 acceptance criteria use headless smoke test (game/tests/smoke.gd) instead of director judgement | Godot has no built-in test runner; smoke test gives mechanical PASS/FAIL with exit code | manual play-check only |
| D-002 | 2026-12-18 | user | Adopt Semantic Versioning (MAJOR.MINOR.PATCH) for releases and updates; reflect in branches, commits, merges, and pull requests via Conventional Commits + release-please | User request; orchestration already predicts semver bumps per session | manual version bumps in project.godot only |
| D-003 | 2026-12-17 | user | Game name is "Royaume" (working name becomes final name) | User settled the open decision during T-003 session agenda | keep deferring the name |
| D-004 | 2026-12-17 | user | Tighten AC verify commands in T-002, T-003, T-004 to use grep -w word boundaries (contracts v2, v1 archived); Director instructed this cleanup in chat | Apply F-001 proposal retroactively without changing game behavior | leave loose substrings |
| D-005 | 2026-12-17 | user | Fix all open low findings F-002, F-004, F-005, F-006; put the open proposals into the future plan; then open the Phase 3 session | Director instruction in chat | keep findings as notes only |
| D-006 | 2026-12-17 | planner | Inn cost is 50 money (INN_COST), deducted when placement succeeds; starting money stays 100 | Fixes F-004 with a simple gate; two inns affordable at start | no cost; or a value set later with the build menu |
| D-007 | 2026-12-18 | user | Phase 3 session takes Option A only: town stats HUD and simple budget view (T-007). Tech tree and zoning come in later sessions. | Director accepted Option A at the agenda gate | full Phase 3 in one session; tech tree first |
| D-008 | 2026-12-18 | planner | Budget view shows lifetime totals: income from passerby visits, expenses from inn placement costs, net = income minus expenses. Toggle key is B. Totals are saved with the game. | Smallest useful macro view for T-007 and easy to check | per-day ledger; no saved totals |
