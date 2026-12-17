# Decisions

| ID | Date | By | Decision | Reason | Alternative rejected |
|---|---|---|---|---|---|
| D-001 | 2026-12-17 | planner | Phase 1 acceptance criteria use headless smoke test (game/tests/smoke.gd) instead of director judgement | Godot has no built-in test runner; smoke test gives mechanical PASS/FAIL with exit code | manual play-check only |
| D-002 | 2026-12-18 | user | Adopt Semantic Versioning (MAJOR.MINOR.PATCH) for releases and updates; reflect in branches, commits, merges, and pull requests via Conventional Commits + release-please | User request; orchestration already predicts semver bumps per session | manual version bumps in project.godot only |
| D-003 | 2026-12-17 | user | Game name is "Royaume" (working name becomes final name) | User settled the open decision during T-003 session agenda | keep deferring the name |
| D-004 | 2026-12-17 | user | Tighten AC verify commands in T-002, T-003, T-004 to use grep -w word boundaries (contracts v2, v1 archived); Director instructed this cleanup in chat | Apply F-001 proposal retroactively without changing game behavior | leave loose substrings |
| D-005 | 2026-12-17 | user | Fix all open low findings F-002, F-004, F-005, F-006; put the open proposals into the future plan; then open the Phase 3 session | Director instruction in chat | keep findings as notes only |
| D-006 | 2026-12-17 | planner | Inn cost is 50 money (INN_COST), deducted when placement succeeds; starting money stays 100 | Fixes F-004 with a simple gate; two inns affordable at start | no cost; or a value set later with the build menu |
