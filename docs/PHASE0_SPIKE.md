# Phase 0 Technical Spike: INI Override Semantics in Sea Power v0.9.3

## Engine Inspection Findings (Verified 2026-12-28)

Direct inspection of `Sea Power_Data\Managed\Seapower-Scripts.dll` (Sea Power v0.9.3, Build 261116) confirms the exact set of `#!` INI meta-commands compiled into the engine:

- `#!alias`
- `#!copy`
- `#!extend`
- `#!prepend`
- `#!repeat` / `#!end`

**Critical finding:** There is **no** `#!delete`, `#!remove`, `#!clear`, or `#!unset` meta-command in `Seapower-Scripts.dll`.

## Architectural Implication for Aircraft Loadout Overrides

Because `#!extend` merges keys on top of `original\aircraft\<id>.ini` without a deletion directive:

1. **Additive or in-place key replacements** (changing `AvailableLoadouts=...`, changing `Ammunition=` on an existing `[WeaponSystemN...]` section, or changing `LoadoutDate_*` / `DateBased_*`) can be expressed via `#!extend`, **provided** any unused vanilla `WeaponSystemN` sections are not left active by `NumberOfWeaponSystems` or by unmodified weapon keys.
2. **Station count reductions or clean loadout rewrites** risk inheriting leftover keys/sections from `original\aircraft\<id>.ini` if `#!extend` leaves stale keys behind, whereas a **full-file override** (verbatim vanilla v0.9.3 airframe/sensor/mesh blocks + clean `[WeaponSystems]` & loadout sections) is 100% deterministic with zero ghost inheritance.

## In-Game Verification Checklist (Local Mod Test)

1. Run `.\scripts\sync_to_game.ps1` to deploy `mod\` to:
   `C:\Program Files (x86)\Steam\steamapps\common\Sea Power\Sea Power_Data\StreamingAssets\rubbeldiekatz_historical_aircraft_loadouts\`
2. Launch Sea Power -> **Main Menu > Mod Manager** and confirm **Historical Aircraft Loadouts (`Local`)** appears with its name and description from `_info.ini` and no compatibility warning.
3. Enable **Historical Aircraft Loadouts** above **Base Game** (and optionally alongside **Turning Point: North Sea**).
4. Before Phase 1 implementation begins, test a single `#!extend` vs. full-file override on `usn_f-14a.ini` in Mission Editor (confirming loadout dropdown, 3D pylon ordnance rendering, and zero `ReadAmmoFromHardpointSystem` errors in `Sea Power_Data\logs\*_session_*.html`) and lock the winning pattern for Phases 1-5.