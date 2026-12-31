# Historical Aircraft Loadouts

<p align="center">
  <img src="mod/preview.jpg" alt="Historical Aircraft Loadouts — Source-Verified Vanilla Loadouts" width="460">
</p>

Source-verified, historically accurate **vanilla aircraft loadouts** for **Sea Power: Naval Combat in the Missile Age** (v0.9.3+).

- **Scope:** Vanilla loadouts only — audits all 127 historical military aircraft in Sea Power's 143-aircraft vanilla catalog (leaving 9 civilian airliners and 7 non-historical airframes untouched) using strictly canonical vanilla loadout keys and vanilla munitions (no custom aircraft, no custom weapons, no custom loadout keys)
- **Type:** Data-only INI mod (zero DLLs / no executable code)
- **Steam Workshop Author:** `Rubbeldiekatz`
- **Target Baseline:** Sea Power v0.9.3 (Build 261116)
- **Status:** Work in Progress — see the auto-generated [Verification Matrix](docs/VERIFICATION_MATRIX.md) for live phase progress and per-aircraft statuses across all 143 vanilla aircraft

## Verification Progress

<p>
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="docs/assets/verification-progress-dark.svg">
    <source media="(prefers-color-scheme: light)" srcset="docs/assets/verification-progress-light.svg">
    <img alt="Verification Progress across 127 in-scope historical military Sea Power aircraft (16 of 143 vanilla aircraft excluded)" src="docs/assets/verification-progress-light.svg" width="760">
  </picture>
</p>

All completed aircraft are researched against primary sources, validated against vanilla mission contracts, visually inspected in-game across underside and front-quarter angles, and indexed automatically in the [Verification Matrix](docs/VERIFICATION_MATRIX.md) with links to each aircraft's dossier under [`docs/research/`](docs/research/).

## Core Principles

1. **No inference — source-based facts only:** Every loadout, pylon assignment, rack, drop tank, and operational date traces to verifiable primary or accredited sources (USN NATOPS, USAF `-1`/`-34-1-1` manuals, Royal Navy/RAF Air Publications, Soviet armament manuals, and archival documentation).
2. **Explicit authenticity flags:** Every modified aircraft is tagged either `HISTORICAL_VERIFIED` or `AUTHENTIC_FLAGGED` (where primary documentation is ambiguous or Sea Power's vanilla weapon catalog lacks a specific historical store).
3. **Vanilla-first compatibility:**
   - Uses only Sea Power's 471 vanilla `ammunition/*.ini` assets (no custom munitions; missing historical stores are tracked in [Asset Gaps](docs/ASSET_GAPS.md)).
   - Uses only canonical vanilla `loadout_names.ini` keys and preserves vanilla mission references, keeping full compatibility with official scenarios, Task Force Mode, and Dynamic Campaign Mod.
   - Uses Sea Power's native `DateBased_*` and `LoadoutDate_*` timeline gates reconciled against vanilla `IOCDate` / `FOCDate` values.
   - Leaves the 7 non-historical / what-if vanilla airframes untouched at vanilla defaults.

## Installation & Load Order

### Steam Workshop
Coming soon — the Workshop link will be added here upon initial public release.

### Manual Install (From GitHub)
1. Download or clone this repository.
2. Copy the contents of the `mod/` folder into:
   ```text
   <Sea Power Install Folder>\Sea Power_Data\StreamingAssets\rubbeldiekatz_historical_aircraft_loadouts\
   ```
   (Never modify `StreamingAssets\original\`.)
3. Launch Sea Power, open **Main Menu > Mods**, and enable **Historical Aircraft Loadouts**.

### Recommended Load Order
- Place **Historical Aircraft Loadouts** **above** `Base Game` (`original`).
- Place it **below** any scenario, campaign, or overhaul mod that intentionally requires custom aircraft loadouts.

## Documentation & Research

- [Agent & Audit Pipeline Contract](AGENTS.md) — Deterministic 6-stage research, validation, deployment, and visual verification workflow (`scripts/run_pipeline.ps1`)
- [Mod Concept & Technical Specification](MOD_CONCEPT.md) — Architecture, override rules, QA standards, and phased roadmap
- [Verification Matrix](docs/VERIFICATION_MATRIX.md) — Master status tracker for all 143 vanilla aircraft
- [Research Dossiers](docs/research/) — Per-aircraft vanilla audits, station-by-station breakdowns, and full source citations
- [Asset Gaps](docs/ASSET_GAPS.md) — Documented historical weapons, tanks, and pods absent from Sea Power v0.9.3
- [Weapon IOC & Primary Source Registry](docs/WEAPON_SOURCES.md) — Canonical shared weapon IOC/FOC timelines and live-verified primary source links across vanilla munitions
- [Validated Game & Vanilla Bugs](docs/GAME_BUGS.md) — Tested and validated Sea Power engine, UI, localization, base-asset, and vanilla aircraft INI bugs discovered during auditing
- [Sources & Evidence Hierarchy](docs/SOURCES.md) — Citation tiers and master bibliography
- [Phase 0 Technical Spike](docs/PHASE0_SPIKE.md) — Empirical v0.9.3 INI override architecture verification

## Contributing & Historical Corrections

Source-backed corrections and additional primary references are welcome via GitHub Issues or Pull Requests. Please include verifiable Tier 1–3 citations (manual numbers, page/table references, or archival links) per the [Sources & Evidence Hierarchy](docs/SOURCES.md); unsourced claims or Wikipedia-only citations cannot be accepted.

## Support

This mod is free and open source. If you enjoy the project and want to support the research and maintenance work, voluntary tips are appreciated:

<a href="https://buymeacoffee.com/accid" target="_blank"><img src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png" alt="Buy Me A Coffee" height="41" width="174"></a>

## License & Disclaimer

- **Original mod content:** Licensed under the [Apache License 2.0](LICENSE), covering all original loadout edits, research dossiers, documentation, and validation/build scripts in this repository.
- **Base-game assets:** Underlying Sea Power `.ini` configuration data retained in full-file aircraft overrides remains the intellectual property of Triassic Games and MicroProse Software and is distributed solely for non-commercial Sea Power modding in accordance with MicroProse and Steam Workshop terms.
