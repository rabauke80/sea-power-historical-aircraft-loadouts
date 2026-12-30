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
5. **Mandatory user-approval stop gate:** NEVER edit or create `mod/aircraft/<id>.ini` before presenting a structured **Finding / Verdict / Proposed Change** audit table and receiving explicit user approval.
6. **Submodel visibility safety:** NEVER add an entry to `SubModelsToHide` unless vanilla already hides that submodel under equivalent stores or the exact change is visually verified from underside and front/side-quarter 3D angles in Unit Reference.
7. **Live URL verification:** Every cited URL must return HTTP 200 (or verified non-404 status) via `scripts/check_source_links.ps1` before committing.
8. **Dossier hygiene:** Never use internal option-letter/option-number shorthand or the author slug `rubbeldiekatz` inside any `docs/research/*/*.md` file (use `mod or aircraft errors/warnings` for log checks).
9. **Git privacy & attribution:** Always commit with repo-local identity `rabauke80 <67376231+rabauke80@users.noreply.github.com>` and include `Co-authored-by: Perplexity <noreply@perplexity.ai>` once at the end of the commit message.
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

### Stage 2 — Research & Pre-Approval Audit (MANDATORY STOP GATE)

1. Research Tier 1/2 primary sources (NAVAIR NATOPS / SAC, USAF `-1`/`-34-1-1`, Royal Navy/RAF APs, NHHC Command Operation Reports, DTIC/NWC technical reports, archival museum specs) covering:
   - Exact airframe variant, empty weight, internal fuel, catapult/field MTOW, and station-by-station structural/wet limits.
   - Internal gun rounds, countermeasures, sonobuoy/bay capacities (`*Positions=` counts), and avionics/radar era capabilities.
   - Every explicit `AvailableLoadouts` key, every implicit loadout (`Empty`, `Ferry`, `Default`), rack/pylon fit, `SubModelsToHide` sibling parity, drop tank compatibility, and every `DateBased_*` / `LoadoutDate_*` year.
2. Live-check every candidate URL before citing it (verify HTTP 200 or non-404 status).
3. **STOP and present the audit to the user** with:
   - Airframe weight/station baseline, Stage 1 anomaly disposition, and vanilla mission contracts.
   - Explicit **Finding / Verdict / Proposed Change** table accounting for every `DateBased_*` / `LoadoutDate_*` gate, every explicit loadout, and implicit `Empty` / `Ferry` / `Default`.
   - Any candidate `docs/ASSET_GAPS.md` entries or `AUTHENTIC_FLAGGED` trade-offs.
   - Wait for explicit user approval before modifying any INI.

### Stage 3 — Scaffold & Implement

1. Generate the schema-locked dossier skeleton (after approval):
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\new_aircraft_dossier.ps1 -AircraftId <aircraft_id>
   ```
   (Pass `-Status AUTHENTIC_FLAGGED` if flagged, or `-VanillaVerified` if vanilla INI needs zero edits.)
2. Copy `original/aircraft/<aircraft_id>.ini` to `mod/aircraft/<aircraft_id>.ini` (full-file override) and apply **only** the user-approved changes.
3. Complete `docs/research/<prefix>/<aircraft_id>.md` replacing every `TODO` marker, following the exact 5 canonical H2 headings and table schemas enforced by `scripts/validate_mod.ps1`.
4. Add any newly verified weapon IOC/FOC entries to `docs/WEAPON_SOURCES.md`, any missing historical stores to `docs/ASSET_GAPS.md`, and any newly tested and validated Sea Power engine, UI, base-asset, or vanilla-INI bugs to `docs/GAME_BUGS.md`.

### Stage 4 — Automated Verification Gate

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\run_pipeline.ps1 -Stage verify -AircraftId <aircraft_id>
```

Chains fail-fast in strict order:
1. Enforces zero `TODO` / `example.invalid` placeholders in the target dossier.
2. Runs `scripts/update_verification_matrix.ps1` (regenerates `docs/VERIFICATION_MATRIX.md` and `docs/assets/verification-progress-{light,dark}.svg` — always commit the updated SVGs alongside the matrix).
3. Runs `scripts/check_source_links.ps1` (live-verifies every URL in the target dossier and shared registries using a 30-minute session cache in `tmp/link_cache.json` for PASS/WARN hits; pass `-NoCache` to force live requests or `-FullLinkCheck` for a full-repo sweep).
4. Runs `scripts/validate_mod.ps1` (validates INI syntax, vanilla ammo/loadout/mission contracts, clean `Empty` hygiene, `SubModelsToHide` rack parity warnings, `Type=Container` `SalvoFireAmount`, `IOCDate`/`FOCDate` alignment, dossier schema, `docs/GAME_BUGS.md` registry schema, and matrix parity).

### Stage 5 — Deploy & In-Game Visual Inspection

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\run_pipeline.ps1 -Stage deploy -AircraftId <aircraft_id>
```

1. Re-runs the full Stage 4 verification chain, mirrors `mod/` to `StreamingAssets\rubbeldiekatz_historical_aircraft_loadouts` via `scripts/sync_to_game.ps1` (unvalidated files can never be synced), and prints a deterministic **Unit Reference Visual Inspection Checklist** covering all explicit + implicit loadouts, `DateBased_*`/`LoadoutDate_*` tooltips, and `SubModelsToHide` diffs against vanilla.
2. Commit and push the verified implementation if the user inspects in batches, or inspect immediately in Sea Power **Unit Reference**:
   - Verify `Source: Historical Aircraft Loadouts`, gun rounds, countermeasures, and every `DateBased_*` / `LoadoutDate_*` tooltip.
   - Inspect every loadout from underside and front/side-quarter angles for pylon gaps, clipping, floating stores, or stray racks.
   - If any visual defect or previously unknown Sea Power bug appears, diagnose first, log any tested and validated engine/UI/vanilla-INI bug in `docs/GAME_BUGS.md`, propose the fix for user approval, re-run Stage 4 & Stage 5, and re-inspect.
   - If the aircraft defines `_<Nation>` overrides for a nation other than `[Default]` in `*_squadrons.ini`, validate those overrides via live **Mission Editor** spawns (Unit Reference `Replace` and Mission Editor tooltips are affected by `BUG-001` and `BUG-002` in `docs/GAME_BUGS.md`).

### Stage 6 — Post-Check & Visual Verification Release

1. Update `## In-Game Verification` in `docs/research/<prefix>/<aircraft_id>.md` using the standardized format:
   ```markdown
   ## In-Game Verification

   - **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on YYYY-MM-DD.
   - **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all N loadouts plus `DateBased_*` tooltips on YYYY-MM-DD: <concise loadout & tooltip findings>, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
   ```
2. Run the post-check gate:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\run_pipeline.ps1 -Stage postcheck -AircraftId <aircraft_id>
   ```
   Chains fail-fast:
   - Scans Sea Power's `Player.log` for any error/warning referencing the mod or `<aircraft_id>`.
   - Confirms `## In-Game Verification` contains zero `Pending`/`TODO` markers and starts with `Passed`.
   - Verifies repo-local git author identity (`rabauke80 <67376231+rabauke80@users.noreply.github.com>`).
   - Runs a final `scripts/validate_mod.ps1` pass (`0 errors`).
3. Commit and push to `origin/main`.
