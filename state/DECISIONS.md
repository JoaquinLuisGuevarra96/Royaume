# Decisions

| ID | Date | By | Decision | Reason | Alternative rejected |
|---|---|---|---|---|---|
| D-001 | 2026-12-17 | planner | Phase 1 acceptance criteria use headless smoke test (game/tests/smoke.gd) instead of director judgement | Godot has no built-in test runner; smoke test gives mechanical PASS/FAIL with exit code | manual play-check only |
| D-002 | 2026-12-18 | user | Adopt Semantic Versioning (MAJOR.MINOR.PATCH) for releases and updates; reflect in branches, commits, merges, and pull requests via Conventional Commits + release-please | User request; orchestration already predicts semver bumps per session | manual version bumps in project.godot only |
| D-003 | 2026-12-17 | user | Game name is "Royaume" (working name becomes final name) | User settled the open decision during T-003 session agenda | keep deferring the name |
