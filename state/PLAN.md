# Plan

## Goal
Record Director feedback: tech tree v1 (T-008) is a rough sketch only, not the final design (D-012). Label it as a sketch in the docs and plan tech tree v2 (T-010), which ties techs to present features (inn, passerbys, income, budget). (AGENDA_ACCEPTED by Director feedback in chat.)

## Milestones
- T-009: Record tech tree v1 as a sketch and plan tech tree v2 — accepted

## Scope
In: DECISIONS.md D-012; SYSTEMS.md section 7 note that tech tree v1 is a sketch and must connect to present features; ROADMAP.md Phase 3, Phase 9 and Next Step; TASKS.md T-009 and T-010; TODO.md.
Out: code changes, tech effects, new techs, zoning, event code.

## Budgets
- iterations: 20
- attempts per task: 5
- wall clock: 4 h

## Open questions
- Tech tree v2 design: which present-feature techs and what effects (does not block T-009).
- Final list of buildings for v1.
- Trigger for The Great Sickness event (TBD).

## Agenda (step [0], accepted 2026-12-18T09:43:13Z)
- Ready tasks: T-009 record tech tree v1 as a sketch and plan tech tree v2 (direct, requirements, low risk). T-010 tech tree v2 (controlled, development) planned after T-009.
- Blocked tasks: none.
- Deferred tasks: The Great Sickness event (D-009); zoning (later Phase 3 session).
- Open decisions: tech tree v2 design; final v1 building list; event trigger TBD.
- Accepted option: record Director feedback on tech tree v1 as a sketch and plan v2.
- This session will NOT do: code changes, tech effects, new buildings, zoning, event code.
- Predicted semver bump: PATCH (docs commit). Branch: docs/tech-tree-sketch-note. Hold: none.
- Review mode: direct route (docs only, no behaviour change).

## Commit outline
1. docs(state): record tech tree v1 as a sketch and plan v2
2. docs(state): close tech tree sketch note session

## Carry-forward (written at session close)
- D-012: tech tree v1 (T-008) is a rough sketch only, not the final design. It has 5 techs with later-phase unlock notes and no gameplay effects.
- The final tech tree must be fuller and must connect to present features (inn, passerbys, income, budget). SYSTEMS.md section 7 and ROADMAP.md Phase 3, Phase 9 and Next Step are updated.
- T-010 (tech tree v2: present-feature techs) is ready (controlled, development). Contract not authored yet; co-sign needed.
- Phase 3 remaining: zoning (residential, commercial, farming) for a later session.
- Open decisions: tech tree v2 design; final v1 building list; start trigger for The Great Sickness event (TBD).
- Open proposal: cover UI key handlers in the smoke test (F-007, F-010).
- Next smallest coherent step: open a new session for T-010 (tech tree v2) or zoning.
