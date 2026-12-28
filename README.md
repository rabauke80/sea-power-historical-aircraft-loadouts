# Historical Aircraft Loadouts (Sea Power Mod)

Source-verified, historically accurate aircraft loadouts for vanilla **Sea Power: Naval Combat in the Missile Age** (v0.9.3+).

- **Steam Workshop Author:** `Rubbeldiekatz`
- **Mod Display Name:** `Historical Aircraft Loadouts`
- **Local `StreamingAssets` Folder:** `rubbeldiekatz_historical_aircraft_loadouts`
- **Repository:** https://github.com/rabauke80/sea-power-historical-aircraft-loadouts

## Core Principles

1. **No inference - source-based facts only:** Every loadout edit is backed by verifiable primary/official sources (NATOPS, USAF `-1`/`-34-1-1`, Royal Navy/RAF, Soviet manuals, or accredited aviation historiography).
2. **Explicit authenticity flagging:** Loadouts are either historically verified (`HISTORICAL_VERIFIED`) or explicitly flagged as authentic where primary documentation is ambiguous or vanilla weapon assets are absent (`AUTHENTIC_FLAGGED`).
3. **Vanilla-first compatibility (v1.0):**
   - Only Sea Power's 471 vanilla `ammunition/*.ini` assets are used (no custom munitions in v1.0).
   - Only existing vanilla `loadout_names.ini` keys are used (preserves compatibility with missions and Dynamic Campaign mods).
   - The 7 non-historical / what-if vanilla airframes remain untouched at vanilla defaults.

## Repository Structure

```text
+-- MOD_CONCEPT.md              # Full architectural & research specification
+-- docs/
|   +-- VERIFICATION_MATRIX.md  # 143/143 vanilla aircraft tracker
|   +-- ASSET_GAPS.md           # Missing vanilla munitions log (Option A)
|   +-- SOURCES.md              # 4-tier source hierarchy & bibliography
|   +-- PHASE0_SPIKE.md         # v0.9.3 INI override technical spike notes
|   +-- research/               # Per-aircraft research dossiers
+-- mod/                        # Clean Steam Workshop payload ONLY
|   +-- _info.ini
|   +-- aircraft/
+-- workshop/                   # Steam Workshop BBCode description & changenotes
+-- scripts/
    +-- validate_mod.ps1        # Automated INI, ammo, loadout-key & hygiene checks
    +-- sync_to_game.ps1        # Mirrors mod/ to Sea Power StreamingAssets
```

## Local Development Workflow

1. Edit aircraft overrides inside `mod/aircraft/` and document sources in `docs/research/`.
2. Validate:
   ```powershell
   .\scripts\validate_mod.ps1
   ```
3. Sync clean payload to Sea Power's `StreamingAssets\rubbeldiekatz_historical_aircraft_loadouts\`:
   ```powershell
   .\scripts\sync_to_game.ps1
   ```
4. Enable **Historical Aircraft Loadouts (Local)** in Sea Power's in-game **Mod Manager** and test.