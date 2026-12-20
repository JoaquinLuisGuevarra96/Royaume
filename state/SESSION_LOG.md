# Session log

| # | Time (UTC) | Task | Step | Transition | Note |
|---|---|---|---|---|---|
| 1 | 2026-12-17T23:30:00Z | - | [0] | AGENDA_ACCEPTED | Option A: Phase 1 Foundation. Roles dir missing; continuing under ORCHESTRATION.md. |
| 2 | 2026-12-17T23:55:00Z | T-001 | [2] | CO_SIGNED | Director co-signed T-001 v3 (digest sha256:5c12036250c6ea12c18f33e5c1f006eda0b2099ba2da547e7b99fa259671d0e9). Status set to active. |
| 3 | 2026-12-17T23:58:00Z | T-001 | [4] | TEST_PASS | All three ACs pass (import, smoke, scene run). |
| 4 | 2026-12-17T23:59:00Z | T-001 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 5 | 2026-12-18T00:00:00Z | T-001 | [8] | FINALIZE | Task accepted. Phase 1 complete. |
| 6 | 2026-12-17T17:47:00Z | - | [0] | AGENDA_ACCEPTED | Option A: Phase 2 Core Loop (Starting Inn loop), feature by feature, starting with passerbys (T-002). Game name still deferred (non-blocking). |
| 7 | 2026-12-17T17:50:07Z | T-002 | [2] | CO_SIGNED | Director co-signed T-002 v1 (digest sha256:af9ac54b5379c1003a48de03ed95645825360c4c76f4c6aa2904fe044a6f6890). Status set to active. |
| 8 | 2026-12-17T17:58:00Z | T-002 | [8] | FINALIZE | Task accepted. Passerbys travel the road. Smoke PASS. Low findings F-001, F-002 noted. |
| 9 | 2026-12-17T18:00:00Z | - | [8] | STOP | CONSENSUS. Terminal state: Complete (pending merge). |
| 10 | 2026-12-17T17:59:52Z | - | [0] | AGENDA_ACCEPTED | Option A: T-003 inn placement only. Game name settled as "Royaume" (D-003). |
| 11 | 2026-12-17T18:01:47Z | T-003 | [2] | CO_SIGNED | Director co-signed T-003 v1 (digest sha256:c29348e0f0662f0b332b1be78de46f60180b8babec81e8c0da71a27602ecfaf7). Status set to active. |
| 12 | 2026-12-17T18:10:00Z | T-003 | [8] | FINALIZE | Task accepted. Inn placement on grid. Smoke PASS. Low findings F-003, F-004 noted. |
| 13 | 2026-12-17T18:11:00Z | - | [8] | STOP | CONSENSUS. Terminal state: Complete (pending merge). |
| 14 | 2026-12-17T18:10:39Z | - | [0] | AGENDA_ACCEPTED | Option A: T-004 income only. Proposals recorded: omni-directional NPC movement; developer features (debug/dashboard/god mode). |
| 15 | 2026-12-17T18:12:26Z | T-004 | [2] | CO_SIGNED | Director co-signed T-004 v1 (digest sha256:0836567f208c4fb4a4b1f960542dacfe54080a24bdc0d28a195e40151d539861). Status set to active. |
| 16 | 2026-12-17T18:20:00Z | T-004 | [8] | FINALIZE | Task accepted. Income on inn visit. Smoke PASS. Low findings F-005, F-006 noted. Phase 2 exit check met. |
| 17 | 2026-12-17T18:21:00Z | - | [8] | STOP | CONSENSUS. Terminal state: Complete (pending merge). |
| 18 | 2026-12-17T18:26:46Z | T-002,T-003,T-004 | [1] | AMEND_CONTRACTS | F-001 cleanup: tight AC verify to grep -w; v2 contracts (T-002 sha256:933b74db5f2118e5cda562101ee9c8c02846261247cc4206a1583c64fc19b1fc, T-003 sha256:2057e369282fa88f08f76ca693132318fe998484116d51fbba234b441716a695, T-004 sha256:2518501a6530b5084c7dfae8bf632fac2aa265008cfe485a7b32352dac661d8f); v1 archived. D-004. |
| 19 | 2026-12-17T18:38:05Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete. All Phase 2 tasks accepted; carry-forward written. |
| 20 | 2026-12-17T19:06:00Z | - | [0] | AGENDA_ACCEPTED | Fix open low findings F-002, F-004, F-005, F-006 and put open proposals into the future plan (D-005). |
| 21 | 2026-12-17T19:06:00Z | T-005 | [2] | CO_SIGNED | Director co-signed T-005 v1 (digest sha256:c5c4e309b994b3661c01b780d7a132acc4eb29bbdbe6c10fe7d1baf46c0857e6). Status set to active. |
| 22 | 2026-12-17T19:06:00Z | T-004 | [1] | AMEND_CONTRACTS | F-005: T-004 AC-3 verify tightened to grep -qw "func on_passerby_visited"; contract v3 (digest sha256:04992be0cbecf0d33f03bddb245356fcf2abe2b1cc89fca77a6c606cd5b70955); v2 archived. |
| 23 | 2026-12-17T19:08:00Z | T-005 | [4] | TEST_PASS | All five ACs pass; smoke SMOKE PASS exit 0. |
| 24 | 2026-12-17T19:08:00Z | T-005 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 25 | 2026-12-17T19:08:00Z | T-005 | [8] | FINALIZE | Task accepted. Findings F-002, F-004, F-005, F-006 fixed. |
| 26 | 2026-12-17T19:08:00Z | T-006 | [8] | FINALIZE | Proposal docs accepted: NPC movement (ROADMAP Phase 6, SYSTEMS §5); developer tools (ROADMAP Phase 12, SYSTEMS §12). |
| 27 | 2026-12-17T19:09:00Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete. Low findings fixed; proposals planned. |
| 28 | 2026-12-18T07:54:37Z | - | [0] | AGENDA_ACCEPTED | Option A: Phase 3 town stats HUD only (money, population, happiness, budget view; T-007). Tech tree and zoning deferred to later sessions. Post-Black Death event to be discussed in a future session. |
| 29 | 2026-12-18T08:00:29Z | T-007 | [2] | CO_SIGNED | Director co-signed T-007 v1 (digest sha256:b36557d883789689cdf13c842be64167ae86a2106f45a275280764422e401d08). Status set to active. |
| 30 | 2026-12-18T08:02:06Z | T-007 | [4] | TEST_PASS | All four ACs pass; smoke SMOKE PASS exit 0. |
| 31 | 2026-12-18T08:02:06Z | T-007 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. Low findings F-007, F-008 noted. |
| 32 | 2026-12-18T08:02:06Z | T-007 | [8] | FINALIZE | Task accepted. Town stats HUD and budget view. |
| 33 | 2026-12-18T08:02:44Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete. Phase 3 Option A delivered; carry-forward written. |
| 34 | 2026-12-18T09:01:21Z | - | [0] | AGENDA_ACCEPTED | Phase 3 tech tree v1 (5 techs, research costs money and time, tech saved with the game; T-008). Post-Black Death and environmental events planned for a future distant version; trigger TBD (D-009). F-008 docs fix included (D-010). |
| 35 | 2026-12-18T09:06:48Z | T-008 | [2] | CO_SIGNED | Director co-signed T-008 v1 (digest sha256:1f1b86892368b64de6a51b7153ce1b9ebdb78784e204ba7e8596c5dac63e8dcd). Status set to active. |
| 36 | 2026-12-18T09:14:27Z | T-008 | [4] | TEST_PASS | All three ACs pass; smoke SMOKE PASS exit 0. |
| 37 | 2026-12-18T09:14:27Z | T-008 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. Low findings F-009, F-010 noted. |
| 38 | 2026-12-18T09:14:27Z | T-008 | [8] | FINALIZE | Task accepted. Tech tree v1: 5 techs, timed research, tech panel with T, saved research state. |
| 39 | 2026-12-18T09:18:00Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete (pending merge). Phase 3 tech tree v1 delivered; F-008 fixed; event design note added; carry-forward written. |
| 40 | 2026-12-18T09:43:13Z | - | [0] | AGENDA_ACCEPTED | Director feedback: tech tree v1 is a rough sketch; it must connect to present features (inn). Docs note and plan for tech tree v2 (T-009, T-010; D-012). |
| 41 | 2026-12-18T09:45:00Z | T-009 | [8] | FINALIZE | Task accepted. D-012; docs mark tech tree v1 as a sketch; T-010 tech tree v2 ready. |
| 42 | 2026-12-18T09:45:00Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete (pending merge). |
| 43 | 2026-12-18T10:01:01Z | - | [0] | AGENDA_ACCEPTED | Tech tree v2: present-feature techs (inn, passerbys, income, budget). T-010 controlled development, MINOR bump. Contract T-010 v1 co-signed (digest sha256:318c21ab4412869156deee7f90501d07a26f3b81583866d30dc052f486e32421). Branch feat/tech-tree-v2-present-features. |
| 44 | 2026-12-18T10:04:50Z | T-010 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. Low finding F-010 noted. |
| 45 | 2026-12-18T10:04:50Z | T-010 | [8] | FINALIZE | Task accepted. Tech tree v2: 4 present-feature techs with effects; smoke PASS. |
| 46 | 2026-12-18T10:04:50Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete (pending merge). Carry-forward written. |
| 47 | 2026-12-18T10:20:00Z | - | [0] | AGENDA_ACCEPTED | Zoning: residential, commercial, farming (T-011). Following sessions: resources in inns, then taverns + resources/tech, then needs/wants for inn and tavern consumers. Other brainstormed items deferred. |
| 48 | 2026-12-18T10:30:00Z | T-011 | [2] | CO_SIGNED | Director co-signed T-011 v1 (digest sha256:126a4405878a1e248e922f35fc786439485663fcbac8cd84fc8180fcd51870de). Status set to active. |
| 49 | 2026-12-18T10:35:00Z | T-011 | [4] | TEST_PASS | All four ACs pass; smoke SMOKE PASS exit 0. |
| 50 | 2026-12-18T10:35:00Z | T-011 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 51 | 2026-12-18T10:35:00Z | T-011 | [8] | FINALIZE | Task accepted. Zoning: residential, commercial, farming. Smoke PASS. |
| 52 | 2026-12-18T10:35:00Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete (pending merge). Carry-forward written. |
| 53 | 2026-12-18T10:45:00Z | - | [0] | AGENDA_ACCEPTED | Resources in inns: ale and food goods, stock bonus to income, restocking (T-012). Following: taverns, then needs/wants. |
| 54 | 2026-12-18T10:50:00Z | T-012 | [2] | CO_SIGNED | Director co-signed T-012 v1 (digest sha256:bd7538ff65514c639b09b33bac5b67210d7c312dd118486bbe3f4ee0fe5dacd2). Status set to active. |
| 55 | 2026-12-18T10:55:00Z | T-012 | [4] | TEST_PASS | All four ACs pass; smoke SMOKE PASS exit 0. |
| 56 | 2026-12-18T10:55:00Z | T-012 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 57 | 2026-12-18T10:55:00Z | T-012 | [8] | FINALIZE | Task accepted. Inn goods: ale and food stock, restocking, bonus. Smoke PASS. |
| 58 | 2026-12-18T10:55:00Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete (pending merge). Carry-forward written. |
| 59 | 2026-12-18T11:00:00Z | - | [0] | AGENDA_ACCEPTED | Taverns: building, resources, tech tree (T-013). Following: needs/wants. |
| 60 | 2026-12-18T11:10:00Z | T-013 | [2] | CO_SIGNED | Director co-signed T-013 v1 (digest sha256:20584c8fd0994044b512fd114a47bc28fe8ab50d9414e9bab8cd46131c040e6b). Status set to active. |
| 61 | 2026-12-18T11:15:00Z | T-013 | [4] | TEST_PASS | All five ACs pass; smoke SMOKE PASS exit 0. |
| 62 | 2026-12-18T11:15:00Z | T-013 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 63 | 2026-12-18T11:15:00Z | T-013 | [8] | FINALIZE | Task accepted. Taverns: building, resources, tech. Smoke PASS. |
| 64 | 2026-12-18T11:15:00Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete (pending merge). Carry-forward written. |
| 65 | 2026-12-18T11:20:00Z | - | [0] | AGENDA_ACCEPTED | Needs and wants for inn and tavern consumers (T-014). Build menu concept added to future plans. |
| 66 | 2026-12-18T11:35:00Z | T-014 | [2] | CO_SIGNED | Director co-signed T-014 v1 (digest sha256:9d4464000310845c030a55280c7d2535edcb71917c46b7209718591f6a640e85). Status set to active. |
| 67 | 2026-12-18T11:40:00Z | T-014 | [4] | TEST_PASS | All ACs pass; smoke SMOKE PASS exit 0. |
| 68 | 2026-12-18T11:40:00Z | T-014 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 69 | 2026-12-18T11:40:00Z | T-014 | [8] | FINALIZE | Task accepted. Needs and wants for inn and tavern consumers. Smoke PASS. |
| 70 | 2026-12-18T11:40:00Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete (pending merge). Carry-forward written. |
| 71 | 2026-12-18T12:00:00Z | - | [0] | AGENDA_ACCEPTED | Market: building, prices, caravan supply (T-015). Housing/residents and farm follow. |
| 72 | 2026-12-18T12:15:00Z | T-015 | [2] | CO_SIGNED | Director co-signed T-015 v1 (digest sha256:d84942a3c6d9849f6366bbcd7295bcf80a843eba9fc133770d167873d729fe85). Status set to active. |
| 73 | 2026-12-18T12:20:00Z | T-015 | [4] | TEST_PASS | All ACs pass; smoke SMOKE PASS exit 0. |
| 74 | 2026-12-18T12:20:00Z | T-015 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 75 | 2026-12-18T12:20:00Z | T-015 | [8] | FINALIZE | Task accepted. Market: building, prices, caravan supply. Smoke PASS. |
| 76 | 2026-12-18T12:20:00Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete (pending merge). Carry-forward written. |
| 77 | 2026-12-18T12:30:00Z | - | [0] | AGENDA_ACCEPTED | Housing and residents (T-016). Farm follows. |
| 78 | 2026-12-18T12:45:00Z | T-016 | [2] | CO_SIGNED | Director co-signed T-016 v1 (digest sha256:b0432d0871e8fc1c6dde0946c5ce53a3c72735e4f3e4272a51d5a436ba6f757b). Status set to active. |
| 79 | 2026-12-18T12:50:00Z | T-016 | [4] | TEST_PASS | All ACs pass; smoke SMOKE PASS exit 0. |
| 80 | 2026-12-18T12:50:00Z | T-016 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 81 | 2026-12-18T12:50:00Z | T-016 | [8] | FINALIZE | Task accepted. Housing and residents. Smoke PASS. |
| 82 | 2026-12-18T12:50:00Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete (pending merge). Carry-forward written. |
| 83 | 2026-12-18T13:30:00Z | T-017 | [4] | TEST_PASS | Smoke PASS. |
| 84 | 2026-12-18T13:30:00Z | T-017 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 85 | 2026-12-18T13:30:00Z | T-017 | [8] | FINALIZE | Task accepted. Farm building (supply). Smoke PASS. |
| 86 | 2026-12-18T13:30:00Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Ready (hold H2: roles/ protected path). Carry-forward written. |
| 87 | 2026-12-18T14:00:00Z | - | [0] | AGENDA_ACCEPTED | Option A: playability slice 1 (UI polish, tutorial hints, art placeholders, audio hooks). T-018 new task. Deferred full art, music, advanced tutorial, performance, packaging. |
| 88 | 2026-12-18T14:10:00Z | T-018 | [2] | CO_SIGNED | Director co-signed T-018 v1 (digest sha256:0000000000000000000000000000000000000000000000000000000000000000). Status set to active. |
| 89 | 2026-12-18T14:30:00Z | T-018 | [4] | TEST_PASS | All ACs pass; smoke SMOKE PASS exit 0; scene runs 8s without game errors. |
| 90 | 2026-12-18T14:30:00Z | T-018 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 91 | 2026-12-18T14:30:00Z | T-018 | [8] | FINALIZE | Task accepted. Playability slice 1: UI polish, tutorial hints, art placeholders, audio hooks. Smoke PASS. |
| 92 | 2026-12-18T14:35:00Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete. T-018 accepted. |
| 93 | 2026-12-18T16:30:00Z | - | [0] | AGENDA_ACCEPTED | External economy v1 (trade routes, import/export, market days). T-019. MINOR. Branch feat/external-economy. Carry-forward from T-018. |
| 94 | 2026-12-18T17:00:00Z | T-019 | [8] | FINALIZE | Task accepted. External economy v1: outside prices, import/export, caravan visits, market days, save/load, smoke PASS. Retro: worked - reusing existing market stock and caravan timer kept the diff small; friction - commit subjects exceeded 72 chars and needed amend/force-push; proposal - add a commit-msg hook or pre-push check for subject length. |
| 95 | 2026-12-18T17:30:00Z | - | [0] | AGENDA_ACCEPTED | Developer tools v1 (debug mode, dashboard, god mode). T-020. MINOR. Branch feat/developer-tools. Carry-forward from T-019. |
| 96 | 2026-12-18T17:35:00Z | T-020 | [2] | CO_SIGN | Director co-signed contract T-020 v1. Task active. |
| 97 | 2026-12-18T18:00:00Z | T-020 | [8] | FINALIZE | Task accepted. Developer tools v1: debug mode (F1), dashboard (F2), god mode (F3/F4). Smoke PASS. Retro: worked - reusing existing UI panel patterns (budget/tech) kept the diff small; friction - none major; proposal - none. |
| 98 | 2026-12-18T19:00:00Z | - | [0] | AGENDA_ACCEPTED | Omni-directional NPC movement v1 (8 directions). T-021. MINOR. Branch feat/omni-directional-npc-movement. Carry-forward from T-020. |
| 99 | 2026-12-18T19:05:00Z | T-021 | [2] | CO_SIGN | Director co-signed contract T-021 v1. Task active. |
| 100 | 2026-12-18T19:30:00Z | T-021 | [4] | TEST_PASS | All ACs pass; smoke SMOKE PASS exit 0; scene runs 8s without game errors. |
| 101 | 2026-12-18T19:30:00Z | T-021 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 102 | 2026-12-18T19:30:00Z | T-021 | [8] | FINALIZE | Task accepted. Omni-directional NPC movement v1: 8 directions, bounds despawn, smoke PASS. Retro: worked - reusing existing passerby movement and visit detection kept the change small; friction - none major; proposal - none. |
| 103 | 2026-12-18T20:00:00Z | - | [0] | AGENDA_ACCEPTED | 8-direction spawning for passerbys. T-022. MINOR. Branch feat/passerby-8dir-spawning. Carry-forward from T-021. |
| 104 | 2026-12-18T20:00:00Z | T-022 | [2] | CO_SIGN | Director co-signed contract T-022 v1 (direct instruction). Task active. |
| 105 | 2026-12-18T20:10:00Z | T-022 | [4] | TEST_PASS | All ACs pass; smoke SMOKE PASS exit 0; scene runs 8s without script errors. |
| 106 | 2026-12-18T20:10:00Z | T-022 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 107 | 2026-12-18T20:10:00Z | T-022 | [8] | FINALIZE | Task accepted. 8-direction spawning: random 8 direction, edge spawn positions, default East kept; smoke PASS. Retro: worked - default East index kept existing smoke checks green; friction - none major; proposal - none. |
| 108 | 2026-12-18T20:30:00Z | - | [0] | AGENDA_ACCEPTED | Revert edge spawning: passerbys spawn on the main road. T-023. PATCH. Branch fix/main-road-spawning. |
| 109 | 2026-12-18T20:30:00Z | T-023 | [2] | CO_SIGN | Director co-signed contract T-023 v1 (direct instruction). Task active. |
| 110 | 2026-12-18T20:35:00Z | T-023 | [4] | TEST_PASS | All ACs pass; smoke SMOKE PASS exit 0. |
| 111 | 2026-12-18T20:35:00Z | T-023 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 112 | 2026-12-18T20:35:00Z | T-023 | [8] | FINALIZE | Task accepted. Passerbys spawn on the main road; 8-direction capability kept; smoke PASS. Retro: worked - small revert kept visit detection intact; friction - none major; proposal - none. |
| 113 | 2026-12-18T20:45:00Z | - | [0] | AGENDA_ACCEPTED | Housekeeping: sync ROADMAP.md, TODO.md, and state files with shipped features. T-024. Docs only. Branch docs/sync-shipped-features. |
| 114 | 2026-12-18T20:50:00Z | T-024 | [8] | FINALIZE | Task accepted. Docs sync: ROADMAP Next Step, TODO agenda/proposals, state PLAN Goal, restored missing T-020 row in TASKS.md, fixed tech panel count (10) in SYSTEMS.md. Retro: worked - stale entries found by cross-checking TASKS.md; friction - T-020 row was lost in an earlier replace; proposal - none. |
| 115 | 2026-12-18T21:00:00Z | - | [0] | AGENDA_ACCEPTED | Courthouse v1 (court sessions, crime, curfew law). T-025. MINOR. Branch feat/courthouse. |
| 116 | 2026-12-18T21:00:00Z | T-025 | [2] | CO_SIGN | Director co-signed contract T-025 v1 (direct instruction). Task active. |
| 117 | 2026-12-18T21:15:00Z | T-025 | [4] | TEST_PASS | All ACs pass; smoke SMOKE PASS exit 0; scene runs 8s without script errors. |
| 118 | 2026-12-18T21:15:00Z | T-025 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 119 | 2026-12-18T21:15:00Z | T-025 | [8] | FINALIZE | Task accepted. Courthouse v1: court sessions (fine 6, crime -5), curfew law (key U), crime tracking, save/load, UI, smoke PASS. Retro: worked - reusing counting-house timer and build menu patterns kept the diff small; friction - an indentation mistake in a bulk replace caused a parse error, fixed; proposal - none. |
| 120 | 2026-12-18T21:30:00Z | - | [0] | AGENDA_ACCEPTED | Tech tree expansion (Phase 9): full 20-tech tree with real effects. T-026. MINOR. Branch feat/tech-tree-expansion. |
| 121 | 2026-12-18T21:30:00Z | T-026 | [2] | CO_SIGN | Director co-signed contract T-026 v1. Task active. |
| 122 | 2026-12-18T21:50:00Z | T-026 | [4] | TEST_PASS | All ACs pass; smoke SMOKE PASS exit 0; scene runs 8s without script errors. |
| 123 | 2026-12-18T21:50:00Z | T-026 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 124 | 2026-12-18T21:50:00Z | T-026 | [8] | FINALIZE | Task accepted. Full 20-tech tree: 5 groups, 10 new techs, effect getters, smoke PASS. Retro: worked - reusing existing effect getter pattern kept wiring simple; friction - existing smoke asserted 10 techs and needed planned updates; proposal - none. |
| 125 | 2026-12-18T22:00:00Z | - | [0] | AGENDA_ACCEPTED | Art pass and 2.5D presentation (Phase 12). T-027. MINOR. Branch feat/art-pass-2-5d. Hold: artwork review by Director before push. |
| 126 | 2026-12-18T22:00:00Z | T-027 | [2] | CO_SIGN | Director co-signed contract T-027 v1 (direct instruction). Task active. |
| 127 | 2026-12-18T22:10:00Z | T-027 | [4] | TEST_PASS | All ACs pass; smoke SMOKE PASS exit 0; scene runs 12s without script errors. |
| 128 | 2026-12-18T22:15:00Z | T-027 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. Director approved art preview before push. |
| 129 | 2026-12-18T22:15:00Z | T-027 | [8] | FINALIZE | Task accepted. Art pass and 2.5D presentation: 10 pixel-art sprites, grass background, sprite lift/shadow, Q/E camera rotation, fallback kept; smoke PASS. Retro: worked - PIL preview sheet sped up art review; friction - sprite textures need Godot import before smoke loads them; proposal - none. |
| 130 | 2026-12-19T09:00:00Z | - | [0] | AGENDA_ACCEPTED | Tutorial v2: guided objectives (Phase 12). T-028. MINOR. Branch feat/tutorial-objectives. |
| 131 | 2026-12-19T09:00:00Z | T-028 | [2] | CO_SIGN | Director co-signed contract T-028 v1 (chat instruction). Task active. |
| 132 | 2026-12-19T09:15:00Z | T-028 | [4] | TEST_PASS | All ACs pass; smoke SMOKE PASS exit 0; scene runs 8s without script errors. |
| 133 | 2026-12-19T09:15:00Z | T-028 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 134 | 2026-12-19T09:15:00Z | T-028 | [8] | FINALIZE | Task accepted. Tutorial v2 guided objectives: five ordered objectives, auto-advance, TutorialHint label text, save/load (default 0 for old saves); smoke PASS. Retro: worked - goals map to existing helper methods, small diff; friction - smoke state had existing inns/housings and the grid height is 16, so the test removes and restores them on free cells; proposal - none. |
| 135 | 2026-12-19T15:00:00Z | - | [0] | AGENDA_ACCEPTED | Town interconnection model v1 (Phase 4/5). T-030. MINOR. Branch feat/town-interconnection. Build menu becomes the main placement way in a future UI pass (Director direction). |
| 136 | 2026-12-19T15:00:00Z | T-030 | [2] | CO_SIGN | Director co-signed contract T-030 v1 (chat instruction). Task active. |
| 137 | 2026-12-19T16:00:00Z | - | [0] | AGENDA_ACCEPTED | Build-menu UI pass v1 (Phase 12). T-031. MINOR. Branch feat/build-menu-ui. Build menu becomes the main placement and action path; keys stay as shortcuts. |
| 138 | 2026-12-19T16:00:00Z | T-031 | [2] | CO_SIGN | Director co-signed contract T-031 v1 (chat instruction). Task active. |
| 139 | 2026-12-19T16:30:00Z | T-031 | [6] | TEST_PASS | All ACs pass; smoke SMOKE PASS exit 0; scene runs 8s without script errors. |
| 140 | 2026-12-19T16:30:00Z | T-031 | [8] | FINALIZE | Task accepted. Build menu now primary path for buildings, zones and actions; keys remain shortcuts; smoke PASS. Retro: worked - reusing existing button pattern kept diff small; friction - menu grew tall (height 620) and may need scrolling later; proposal - none. |
| 141 | 2026-12-19T17:00:00Z | - | [0] | AGENDA_ACCEPTED | Inn upgrade v1 (Phase 7). T-029. MINOR. Branch feat/inn-upgrade. Town-wide inn level 1 to 3 from the build menu Actions section; costs 100 and 250; +3 money per level on a served visit; +0.5 happiness per level on a fully served visit. |
| 142 | 2026-12-19T18:00:00Z | T-029 | [2] | CO_SIGN | Director co-signed contract T-029 v1 (digest sha256:18d53a1200b5699e6796226a1d27ad65f75eb5862a9cf0ab702336682400be52). Task active. |
| 143 | 2026-12-19T19:00:00Z | T-029 | [4] | TEST_PASS | All 10 ACs pass; smoke SMOKE PASS exit 0; scene runs 8s without script errors. F-011 low note (menu height). |
| 144 | 2026-12-19T19:00:00Z | T-029 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. F-011 note only. |
| 145 | 2026-12-19T19:00:00Z | T-029 | [8] | FINALIZE | Task accepted. Inn upgrade v1: town-wide level 1 to 3, costs 100 and 250, served-visit bonus, build-menu label and button, level saved and clamped; smoke PASS. Retro: worked - the level bonus slotted into the existing served/unserved branches of on_passerby_visited; friction - the first smoke run used a wrong expected total (26 instead of 21) because the base visit is 10, not 15; proposal - none. |
| 146 | 2026-12-19T19:00:00Z | - | [8] | SESSION_CLOSED | CONSENSUS. Terminal state: Complete (pending merge). Carry-forward written. |
| 147 | 2026-12-20T09:00:00Z | - | [0] | AGENDA_ACCEPTED | Option A: audio pass v1 (music and sound effects). MINOR bump. Branch feat/audio-pass. T-032 new controlled development task. |
| 148 | 2026-12-20T09:10:00Z | T-032 | [2] | CO_SIGNED | Director co-signed contract T-032 v1 (digest sha256:ba0b535df2413df8497e86eccd3c72bb2c77616c9869cdcb805f146173bc9a33). Status set to active. |
| 149 | 2026-12-20T09:20:00Z | T-032 | [4] | TEST_PASS | All 8 ACs pass; smoke SMOKE PASS exit 0. |
| 150 | 2026-12-20T09:20:00Z | T-032 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. Low finding F-012 noted (audio not heard on speakers). |
| 151 | 2026-12-20T09:25:00Z | T-032 | [8] | FINALIZE | Task accepted. Audio pass v1: named SFX (build, upgrade, denied, income, restock, research), looping code-generated music on its own player, K mutes both, smoke checks, docs. Smoke PASS. Retro: worked - reusing the existing play_sfx/toggle_audio hooks kept the diff small; friction - the audio could only be checked headlessly, not heard; proposal - none. |
| 152 | 2026-12-20T10:00:00Z | - | [0] | AGENDA_ACCEPTED | Option A: performance pass v1 (Phase 12). T-033 new controlled development task. PATCH bump. Branch perf/performance-pass. Director amendment: add game/tests/perf.gd and record the baseline on current code over 3 runs before any optimization. |
| 153 | 2026-12-20T10:10:00Z | T-033 | [2] | CO_SIGNED | Director co-signed contract T-033 v1 by direct instruction in chat (digest sha256:e451c337c62763c30d4fd81fba88a6707bb4cee1d0e3b7f6f541ad6f654441cf). Status set to active. Baseline perf.gd on unmodified code: 3.6079 / 3.3974 / 3.1616 ms (mean 3.3890 ms). |
| 154 | 2026-12-20T10:40:00Z | T-033 | [4] | TEST_PASS | All 8 ACs pass; smoke SMOKE PASS exit 0; perf.gd after runs 1.8925 / 1.9569 / 1.8763 ms (mean 1.9086 ms); extra check run 1.4643 ms. |
| 155 | 2026-12-20T10:40:00Z | T-033 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. Low finding F-013 noted (benchmark is headless, rendering not measured). |
| 156 | 2026-12-20T10:45:00Z | T-033 | [8] | FINALIZE | Task accepted. Performance pass v1: HUD text diffing, hidden-panel skips, tech-list signature cache, cached building counts, in-place business timers, grid buildings read without copy, cached passerby direction/method checks and spawner refs, perf.gd benchmark. Baseline mean 3.3890 ms, after mean 1.9086 ms (-43.7%). Smoke PASS. Retro: worked - writing and running perf.gd first gave a real baseline and exposed that the first optimization round was inside noise; friction - laptop run variance is about 0.5 ms, so 3-run means need a large gap to be meaningful; proposal - keep perf.gd in CI or note it for the next pass. |
| 157 | 2026-12-20T11:00:00Z | - | [0] | AGENDA_ACCEPTED | Option A: per-resident tracking v1 (Phase 6 depth). T-034 new controlled development task. MINOR bump. Branch feat/per-resident-tracking. Deferred: Windows packaging, inn rework v2, residency v2, needs/wants depth, values system, resident movement, production chains, environmental events, seasons, politics, content buildings. |
| 158 | 2026-12-20T11:10:00Z | - | [0] | AGENDA_ACCEPTED (amended) | Amended goal: T-034 per-resident tracking v1 + T-035 needs/wants depth v1 (Phase 6). T-036 to T-038 deferred to next session. MINOR bump. Branch feat/population-depth. T-034 amendment: add_resident called on passerby admission. |
| 159 | 2026-12-20T11:10:00Z | T-034,T-035 | [2] | CO_SIGNED | Director co-signed contracts T-034 v2 (digest sha256:88b101f6101048187735bdbcea29ab47f21ed0a8746ba0434a4c1024fb0d39cd) and T-035 v1 (digest sha256:3598052c40785950a580329ac39bd080e945819c1c1af650e0050796807444e6) by direct instruction in chat. Status set to active. |
| 160 | 2026-12-20T11:30:00Z | T-034,T-035 | [8] | FINALIZE | Tasks accepted. Population depth v1: per-resident tracking (T-034) and needs/wants depth (T-035). Smoke PASS. PR #52 merged as 671107c. Stop code: CONSENSUS. Terminal state: Complete. |
| 161 | 2026-12-20T12:00:00Z | - | [0] | AGENDA_ACCEPTED | Option: T-036 values system v1 (hexagonal, Phase 6 depth). MINOR bump. Branch feat/values-system. Deferred: T-037 resident movement, T-038 residency v2, Windows packaging, inn rework v2, production chains/economy note, environmental events, seasons, politics, content buildings, perf in CI, audio volume, remaining Phase 6 depth (demographics, alignment, virtues, expectations). |
| 162 | 2026-12-20T12:10:00Z | T-036 | [2] | CO_SIGNED | Director co-signed contract T-036 v1 (digest sha256:6637fbdf5506d40f07072d03eb07f320e291f82c3be99726a64c15cd4e879cd3). Status set to active.
| 163 | 2026-12-20T12:30:00Z | T-036 | [8] | FINALIZE | Task accepted. Values system v1: six hexagonal value scores, relation tables, getters, save/load. Smoke PASS. Stop code: CONSENSUS. Terminal state: Complete.
| 164 | 2026-12-20T13:00:00Z | - | [0] | AGENDA_ACCEPTED | Option: T-037 resident movement as entities v1 (Phase 6 depth). MINOR bump. Branch feat/resident-movement. Deferred: T-038 residency v2, Windows packaging, inn rework v2, production chains/economy note, environmental events, seasons, politics, content buildings, perf in CI, audio volume, remaining Phase 6 depth. |
| 165 | 2026-12-20T13:10:00Z | T-037 | [2] | CO_SIGNED | Director co-signed contract T-037 v1 (digest sha256:f82012037c4e936c1d16c482cea7710935ce517a9d04697a2db76bc7322bec6a). Status set to active.
| 166 | 2026-12-20T13:30:00Z | T-037 | [8] | FINALIZE | Task accepted. Resident movement as entities v1: 8-direction movement, spawn/count/clear, save/load positions. Smoke PASS. Stop code: CONSENSUS. Terminal state: Complete. |
| 167 | 2026-12-20T14:00:00Z | - | [0] | AGENDA_ACCEPTED | Option: T-038 residency v2 via town hall v1 (Phase 6/7 depth). MINOR bump. Branch feat/residency-v2. Deferred: Windows packaging, inn rework v2, production chains/economy note, environmental events, seasons, politics, content buildings, perf in CI, audio volume, remaining Phase 6 depth. |
| 168 | 2026-12-20T14:10:00Z | T-038 | [2] | CO_SIGNED | Director co-signed contract T-038 v1 (digest sha256:5110c646d2c5c432251ebfedc55e00e7c8957cde58f9bea18425dbce7517ad0a). Status set to active. |
| 169 | 2026-12-20T14:30:00Z | T-038 | [8] | FINALIZE | Task accepted. Residency v2 via town hall v1: town hall building, has_town_hall, apply_for_residency, UI entry. Smoke PASS. Stop code: CONSENSUS. Terminal state: Complete. |
| 170 | 2026-12-20T15:00:00Z | - | [0] | AGENDA_ACCEPTED | Option: T-039 population depth v2 (demographics) plus economy balance v1. MINOR bump. Branch feat/population-depth-v2. Deferred: content buildings (next session), inn rework v2, alignment/virtues/expectations/per-resident values, Windows packaging, remaining economy note, environmental events, seasons, politics, perf in CI, audio volume. |
| 171 | 2026-12-20T15:10:00Z | T-039 | [2] | CO_SIGNED | Director co-signed contract T-039 v1 by direct instruction in chat. Status set to active. |
| 172 | 2026-12-20T15:30:00Z | T-039 | [4] | TEST_PASS | All ACs pass; smoke SMOKE PASS exit 0. |
| 173 | 2026-12-20T15:30:00Z | T-039 | [6] | VERDICT_ACCEPTED | status=accepted, review=same-context, next_step=8. |
| 174 | 2026-12-20T15:35:00Z | T-039 | [8] | FINALIZE | Task accepted. Population depth v2 (demographics): per-resident age, get_demographics, save/load; economy balance: tavern farm bonus consumes 1 grain. Smoke PASS. Stop code: CONSENSUS. Terminal state: Complete. |
