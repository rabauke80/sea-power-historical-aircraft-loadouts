# Phase 0 Technical Spike: INI Override Semantics in Sea Power v0.9.3

## Engine Inspection Findings (Verified 2026-12-28)

Direct inspection of `Sea Power_Data/Managed/Seapower-Scripts.dll` (Sea Power v0.9.3, Build 261116) confirms the exact set of `#!` INI meta-commands compiled into the engine:

- `#!alias`
- `#!copy`
- `#!extend`
- `#!prepend`
- `#!repeat` / `#!end`

**Critical finding:** There is **no** `#!delete`, `#!remove`, `#!clear`, or `#!unset` meta-command in `Seapower-Scripts.dll`.

## Architectural Implication for Aircraft Loadout Overrides

Because `#!extend` merges keys on top of `original/aircraft/<id>.ini` without a deletion directive:

1. **Additive or in-place key replacements** (changing `AvailableLoadouts=...`, replacing an `Ammunition=` value on an existing `[WeaponSystemN...]` section, or editing `LoadoutDate_*` / `DateBased_*`) can be expressed via `#!extend`, **provided** unused vanilla stations are not left active.
2. **Station count reductions or clean loadout rewrites** risk inheriting leftover keys/sections from `original/aircraft/<id>.ini` when using `#!extend`, whereas a **full-file override** (verbatim vanilla v0.9.3 airframe/sensor/mesh blocks plus clean `[WeaponSystems]` and `[WeaponSystem*]` loadout blocks) is 100% deterministic with zero ghost inheritance.

## Locked Override Pattern (Verified on Phase 1 Pilot `usn_f-14a.ini`)

- Because `Seapower-Scripts.dll` provides no `#!delete` or `#!remove` directive, all modified aircraft ship as **full-file overrides** copied verbatim from Sea Power v0.9.3 `original/aircraft/<id>.ini`, with edits strictly confined to `[WeaponSystems]` (`DateBased_*`, `LoadoutDate_*`, `AvailableLoadouts`) and `[WeaponSystem*]` loadout blocks.
- This guarantees deterministic removal of excess vanilla stations (such as reducing `WeaponSystem2Default` on `usn_f-14a` from 4 Phoenixes down to 2 without inheriting vanilla Stations 3 and 4) and clean deletion of ahistorical loadout keys.

## Completed Local Verification Record (2026-12-28)

1. Deployed `mod/` via `scripts/sync_to_game.ps1` to `<Sea Power Install Folder>/Sea Power_Data/StreamingAssets/rubbeldiekatz_historical_aircraft_loadouts/`.
2. Confirmed **Historical Aircraft Loadouts (`Local`)** appears in **Main Menu > Mod Manager** with its `_info.ini` metadata and zero compatibility warnings when enabled above `Base Game`.
3. Verified the locked full-file override pattern in-game on `usn_f-14a.ini` (and all subsequent Phase 1 pilot airframes): Unit Reference shows `Source: Historical Aircraft Loadouts`, all selectable loadouts and 3D pylon attachments render cleanly, and `Sea Power_Data/logs/*_session_*.html` records zero mod or `ReadAmmoFromHardpointSystem` errors.
