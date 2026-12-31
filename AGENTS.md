# Agent & Audit Pipeline Contract (`AGENTS.md`)

This document is the authoritative, step-by-step operating procedure for every AI agent or contributor auditing vanilla Sea Power aircraft for **Historical Aircraft Loadouts**. Follow every stage in exact order without skipping gates.

## Non-Negotiable Rules

1. **No inference — source-based facts only:** Every loadout, station assignment, rack, drop tank, gun round count, and operational era date must trace to verified Tier 1–3 primary/accredited sources (see [`docs/SOURCES.md`](docs/SOURCES.md)). Wikipedia is forbidden in dossiers.
2. **Goal is `HISTORICAL_VERIFIED`:** Use `AUTHENTIC_FLAGGED` only when primary documentation is genuinely ambiguous or Sea Power's vanilla weapon catalog lacks a historical store (document missing assets in [`docs/ASSET_GAPS.md`](docs/ASSET_GAPS.md)).
3. **Vanilla-loadouts-only scope:**
   - Only audit Sea Power's 127 in-scope historical military vanilla aircraft across Phases 1–4 (leave the 7 non-historical and 9 civilian `civ_*` airframes untouched).
   - Only use Sea Power's 471 vanilla `ammunition/*.ini` IDs and canonical `loadout_names.ini` keys.
   - Preserve every vanilla mission-file `LoadoutVariant` and `FlightDeck_ReadyUpTask` contract.
4. **Weapon IOC / FOC reconciliation:** Reconcile every `DateBased_*` chain and `LoadoutDate_*` gate against Sea Power's `IOCDate` / `FOCDate` in `original/ammunition/*.ini` and record newly researched weapons in [`docs/WEAPON_SOURCES.md`](docs/WEAPON_SOURCES.md).
5. **Mandatory user-approval stop gate & explicit recommendation:** NEVER edit or create `mod/aircraft/<id>.ini` before presenting a structured **Finding / Verdict / Proposed Change** audit table and receiving explicit user approval. Whenever a decision or approval from the user is required (Stage 2 audit trade-offs, `HISTORICAL_VERIFIED` vs. `AUTHENTIC_FLAGGED` vs. `OMITTED`, missing-asset substitutes, Stage 5 visual-defect fixes, or batch/scope choices), always state an **explicit recommendation grounded in this repository's core principles** (source-based facts over inference, `HISTORICAL_VERIFIED` goal, vanilla-only scope & mission-contract preservation, clean `Empty`/`Ferry` parity, and 3D visual fidelity).
6. **Submodel visibility safety:** NEVER add an entry to `SubModelsToHide` unless vanilla already hides that submodel under equivalent stores or the exact change is visually verified from underside and front/side-quarter 3D angles in Unit Reference.
7. **Upfront source qualification & live URL verification:** Locate, open, and tier-qualify (`docs/SOURCES.md`) primary sources **before** drafting loadout verdicts in Stage 2a — never draft from shallow search snippets and backfill URLs afterward. Every cited URL must return HTTP 200 (or verified non-404 status) via `scripts/check_source_links.ps1` in Stage 4 and Stage 6 before committing.
8. **Dossier hygiene:** Never use internal option-letter/option-number shorthand or the author slug `rubbeldiekatz` inside any `docs/research/*/*.md` file (use `mod or aircraft errors/warnings` for log checks).
9. **Git hygiene, privacy & no premature commits:** Configure a valid git author identity (`user.name` and `user.email`); prefer a repo-local privacy/noreply address via `git config --local`, and optionally enforce an exact per-machine lock using untracked `git config --local hal.expectedAuthorName` and `hal.expectedAuthorEmail`. When an AI agent authors commit changes, include that tool's standard `Co-authored-by:` trailer once at the end of the commit message. Only commit to `main` after all Stage 6 validations (`-Stage postcheck`) pass; enforce locally with `scripts/install_git_hooks.ps1`.
10. **Implicit `Empty` & `Ferry` parity:** Sea Power exposes `[WeaponSystem*Empty]`, `[WeaponSystem*Ferry]`, and `[WeaponSystem*Default]` automatically in Unit Reference even when omitted from `AvailableLoadouts`. Audit all three on every aircraft: keep `Empty` strictly clean (zero external `Fuel=` or drop tanks, matching `loadout_names.ini`), include implicit `[WeaponSystem*Ferry]` with maximum external drop tanks on every tank-capable fixed-wing aircraft, and flag ahistorical vanilla `Ferry` placeholders (such as cross-nation proxy drop tanks, Soviet `wp_fueltank400_w` tanks on Western helicopters, or non-tank stores) for verification or `docs/ASSET_GAPS.md` logging.
11. **Validated game & vanilla bug tracking:** Whenever a **tested and validated** Sea Power engine, UI, localization, base-asset, or vanilla aircraft INI bug is discovered during any audit, DLL check, or in-game verification, log it in [`docs/GAME_BUGS.md`](docs/GAME_BUGS.md) with concrete reproduction/validation evidence (`UPSTREAM_OPEN`, `FIXED_IN_MOD`, or `UPSTREAM_FIXED`). Never log unverified speculation. Because of `BUG-001`/`BUG-002` (Unit Reference `Replace` and Mission Editor tooltips ignore non-default `_<Nation>` overrides), always validate non-default-nation `_<Nation>` loadout overrides via live **Mission Editor** spawns rather than Unit Reference `Replace`.

## 6-Stage Chained Execution Pipeline

All scripted stages run through the single fail-fast orchestrator `scripts/run_pipeline.ps1`.

### Stage 1 — Prepare (Baseline Extraction)

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\run_pipeline.ps1 -Stage prepare -AircraftId <aircraft_id>
```

- Deterministically extracts vanilla INI across **all** `WeaponSystem<N>` sections (`AvailableLoadouts`, implicit `Empty`/`Ferry`/`Default`, `DateBased_*`, `LoadoutDate_*`, `Fuel=`, `*Positions=` coordinate counts, `SubModelsToHide` matrix, `Type=Container` child ammo, `IOCDate`/`FOCDate`, vanilla mission contracts, and `docs/WEAPON_SOURCES.md` hits) plus automatic anomaly flags (`EMPTY_HAS_FUEL`, `MISSING_FERRY`, `ORPHAN_SALVO`, `DUP_DATEBASED`, `ASYM_WING`, `HIDE_MISMATCH`) to stdout and `tmp/baseline_<aircraft_id>.txt`.
- Refuses to run on the 16 excluded airframes (7 non-historical + 9 civilian `civ_*`).

### Stage 2 — Source Qualification & Pre-Approval Audit (MANDATORY STOP GATE)

1. **Step 2a — Source Acquisition & Qualification (First, before drafting any loadout verdict):**
   - Locate and open Tier 1/2 primary sources first (NAVAIR NATOPS / SAC, USAF `-1`/`-34-1-1`, Royal Navy/RAF APs, Soviet RLE/armament manuals, NHHC Command Operation Reports, DTIC/NWC technical reports, official archival museum specs) plus existing `docs/WEAPON_SOURCES.md` entries.
   - Verify each candidate source upfront: confirm live URL accessibility, confirm Tier 1–3 eligibility under [`docs/SOURCES.md`](docs/SOURCES.md) (Tier 3 requires >=2 independent sources or a Tier 1/2 pair for `HISTORICAL_VERIFIED`; Tier 4 is never cited), confirm it covers the exact modeled airframe variant/block, and confirm the actual pages/tables were read (explicitly disclose if a source could only be accessed partially).
   - Extract all technical facts directly from those opened sources — never draft claims from search snippets and backfill URLs afterward:
     - Exact airframe variant, empty weight, internal fuel, catapult/field MTOW, and station-by-station structural/wet limits.
     - Internal gun rounds, countermeasures, sonobuoy/bay capacities (`*Positions=` counts), and avionics/radar era capabilities.
     - Every explicit `AvailableLoadouts` key, every implicit loadout (`Empty`, `Ferry`, `Default`), rack/pylon fit, `SubModelsToHide` sibling parity, drop tank compatibility, and every `DateBased_*` / `LoadoutDate_*` year.
2. **Step 2b — Pre-Approval Audit & Recommendation (STOP GATE):**
   - Present a **Verified Source Inventory** first (document title, live URL, Tier, variant/block match, exact sections/pages read).
   - Present airframe weight/station baseline, Stage 1 anomaly disposition, and vanilla mission contracts.
   - Present an explicit **Finding / Verdict / Proposed Change** table accounting for every `DateBased_*` / `LoadoutDate_*` gate, every explicit loadout, and implicit `Empty` / `Ferry` / `Default`.
   - Present any candidate `docs/ASSET_GAPS.md` entries or `AUTHENTIC_FLAGGED` trade-offs, with an **explicit recommendation grounded in the repo's core principles** for every decision requiring user approval.
   - Wait for explicit user approval before modifying any INI.

### Stage 3 — Scaffold & Implement

1. Generate the schema-locked dossier skeleton (after approval):
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\new_aircraft_dossier.ps1 -AircraftId <aircraft_id>
   ```
   (Pass `-Status AUTHENTIC_FLAGGED` if flagged, or `-VanillaVerified` if vanilla INI needs zero edits.)
2. Copy `original/aircraft/<aircraft_id>.ini` to `mod/aircraft/<aircraft_id>.ini` (full-file override) and apply **only** the user-approved changes (skip this copy step for `-VanillaVerified` airframes).
3. Complete `docs/research/<prefix>/<aircraft_id>.md` replacing every `TODO` marker while leaving `## In-Game Verification` as `Pending`, following the exact 5 canonical H2 headings and table schemas enforced by `scripts/validate_mod.ps1`.
4. Add any newly verified weapon IOC/FOC entries to `docs/WEAPON_SOURCES.md`, any missing historical stores to `docs/ASSET_GAPS.md`, and any newly tested and validated Sea Power engine, UI, base-asset, or vanilla-INI bugs to `docs/GAME_BUGS.md`.

### Stage 4 — Automated Verification Gate (Pre-Deploy)

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\run_pipeline.ps1 -Stage verify -AircraftId <aircraft_id>
```

Optional standalone dry run when iterating or auditing multiple aircraft before one sync (`-Stage deploy` runs this exact chain automatically). Chains fail-fast in strict order:
1. Enforces zero `TODO` / `example.invalid` placeholders in the target dossier.
2. Runs `scripts/update_verification_matrix.ps1` (regenerates `docs/VERIFICATION_MATRIX.md` and `docs/assets/verification-progress-{light,dark}.svg` — always commit the updated SVGs alongside the matrix).
3. Runs `scripts/validate_mod.ps1` (fast local checks first: INI syntax, vanilla ammo/loadout/mission contracts, clean `Empty` hygiene, `SubModelsToHide` rack parity warnings, `Type=Container` `SalvoFireAmount`, `IOCDate`/`FOCDate` alignment, dossier schema, `docs/GAME_BUGS.md` registry schema, and matrix parity).
4. Runs `scripts/check_source_links.ps1` (live-verifies every URL in the target dossier and changed docs using a 30-minute session cache in `tmp/link_cache.json` for PASS/WARN hits; pass `-NoCache` to force live requests or `-FullLinkCheck` for a full-repo sweep).
5. Verifies configured git author identity (enforcing untracked `hal.expectedAuthorName` / `hal.expectedAuthorEmail` when set locally).

### Stage 5 — Deploy & In-Game Visual Inspection (No `main` Commits)

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\run_pipeline.ps1 -Stage deploy -AircraftId <aircraft_id>
```

1. Runs the full Stage 4 verification chain, mirrors `mod/` to `StreamingAssets\rubbeldiekatz_historical_aircraft_loadouts` via `scripts/sync_to_game.ps1` (unvalidated files can never be synced), records the sync timestamp in `tmp/last_sync_utc.txt`, and prints a deterministic **Unit Reference Visual Inspection Checklist** covering all explicit + implicit loadouts, `DateBased_*`/`LoadoutDate_*` tooltips, and `SubModelsToHide` diffs against vanilla.
2. For batch audits, repeat Stages 1–5 locally before inspecting — **do not commit to `main` prior to in-game inspection and Stage 6 `postcheck`**.
3. Inspect in Sea Power **Unit Reference**:
   - Verify `Source: Historical Aircraft Loadouts`, gun rounds, countermeasures, and every `DateBased_*` / `LoadoutDate_*` tooltip.
   - Inspect every loadout from underside and front/side-quarter angles for pylon gaps, clipping, floating stores, or stray racks.
   - If any visual defect or previously unknown Sea Power bug appears, diagnose first, log any tested and validated engine/UI/vanilla-INI bug in `docs/GAME_BUGS.md`, propose the fix with an explicit core-principles recommendation for user approval, re-run `-Stage deploy`, and re-inspect.
   - If the aircraft defines `_<Nation>` overrides for a nation other than `[Default]` in `*_squadrons.ini`, validate those overrides via live **Mission Editor** spawns (Unit Reference `Replace` and Mission Editor tooltips are affected by `BUG-001` and `BUG-002` in `docs/GAME_BUGS.md`).
4. Run the session log check **before** editing `## In-Game Verification`:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\run_pipeline.ps1 -Stage logcheck -AircraftId <aircraft_id>
   ```
   Confirms `Player.log` is newer than the last sync and contains zero mod or aircraft errors/warnings.

### Stage 6 — Record Verification, Final Gate & Release

1. Update `## In-Game Verification` in `docs/research/<prefix>/<aircraft_id>.md` using the standardized format (only after Stage 5 visual inspection and `-Stage logcheck` pass):
   ```markdown
   ## In-Game Verification

   - **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on YYYY-MM-DD.
   - **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all N loadouts plus `DateBased_*` tooltips on YYYY-MM-DD: <concise loadout & tooltip findings>, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
   ```
2. Run the final pre-commit gate:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\run_pipeline.ps1 -Stage postcheck -AircraftId <aircraft_id>
   ```
   Chains fail-fast in strict order:
   1. Verifies `Player.log` timestamp is newer than the last sync and contains zero mod or aircraft errors/warnings.
   2. Confirms `## In-Game Verification` contains zero `Pending`/`TODO` markers and starts with `Passed`.
   3. Runs `scripts/update_verification_matrix.ps1` and `scripts/validate_mod.ps1` (`0 errors`).
   4. Runs `scripts/check_source_links.ps1 -ChangedOnly` (live-verifies any URLs added or modified during Stage 5/6, such as `docs/GAME_BUGS.md`).
   5. Verifies configured git author identity (enforcing untracked `hal.expectedAuthorName` / `hal.expectedAuthorEmail` when set locally).
3. Commit (guarded by `.git/hooks/pre-commit`, installed via `scripts/install_git_hooks.ps1`) and push to `origin/main`.
