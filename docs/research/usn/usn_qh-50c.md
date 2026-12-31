# Research Dossier: `usn_qh-50c` (QH-50C)

![Verification Status: HISTORICAL_VERIFIED](https://img.shields.io/badge/Verification%20Status-HISTORICAL__VERIFIED-2da44e)

- **Sea Power Aircraft ID:** `usn_qh-50c` (`original/aircraft/usn_qh-50c.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1962|1970` (`original/aircraft/usn_qh-50c_squadrons.ini`, US Navy FRAM destroyers)
- **Modeled Variant:** Gyrodyne QH-50C (pre-1962 DSN-3) Drone Anti-Submarine Helicopter (DASH) — remotely controlled coaxial turboshaft drone (`Boeing T50-BO-8A`, 300 bhp Mil, wooden rotor blades, fixed tail assembly, shipboard radio command guidance from FRAM destroyers, no onboard sensors, guns, or countermeasures; 378 delivered Nov 1962 – Jan 1966, phased out of USN fleet service by 1970).
- **Mod Override File:** `mod/aircraft/usn_qh-50c.ini`

## Weapon IOC / FOC Reconciliation

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Torpedo` | None (hardcoded `usn_mk46_air` across `1962–1970`) | **`0,usn_mk44_air\|1967,usn_mk46_air`** | `usn_mk44_air`: - / 1959; `usn_mk46_air`: 1967 / 1970 | Eliminates anachronistic pre-IOC `Mk 46` carriage in `1962–1966` while authorizing centerline `1x usn_mk46_air` from `IOCDate=1967` through `1970` USN fleet retirement (`NAVAIR 00-110AHD50-3`; `GHHF QH-50C`; `NavWeaps Tech-115`). |

## Hardpoint Mapping

Per `NAVAIR 00-110AHD50-3` (`QH-50C` Standard Aircraft Characteristics, 30 May 1963), empty weight is `1,172 lb` (`532 kg`), internal fuel is `33.6 US gal` JP-5 (`230 lb` / `104 kg`, no external drop tanks), Normal Gross Weight is `2,303 lb` (`2x Mk 44` = `866 lb` payload), maximum sea-level speed is `80 kn`, and combat range is `70.65 nmi` (`27.75 nmi` radius). Vanilla `usn_qh-50c.ini` retains `#Ka-25` Hormone flight-model parameters (`EmptyMass=4765` kg, `MaxFuel=1214` kg, `MaxRange=265` nmi, `MaxSpeedAtSeaLevel=118` kn) and `usn_qh-50c_squadrons.ini` declares `NumberOfSquadrons=2` with only `Squadron1` (`BUG-035`, out of loadout scope). Conventional ASW armament is `2x Mk 44` on side-by-side racks (`Station1`/`Station2`) or `1x Mk 44`/`1x Mk 46` on the centerline rack (`Station3`). Nuclear depth bomb (`Mk 57` / `Mk 17`) is logged in `docs/ASSET_GAPS.md`.

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/usn_qh-50c.ini` |
|---|---|---|---|
| `Station1` | Port Torpedo Rack | Ventral Left (`-0.004,-0.008,0`) | `usn_mk44_air` |
| `Station2` | Starboard Torpedo Rack | Ventral Right (`0.004,-0.008,0`) | `usn_mk44_air` |
| `Station3` | Centerline Weapon Rack | Ventral Centerline (`0,-0.008,0`) | `DateBased_Torpedo` (`usn_mk44_air` / `1967` `usn_mk46_air`) |

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean | **Unchanged** | `HISTORICAL_VERIFIED` | Clean airframe with zero stores or external fuel, matching `loadout_names.ini`. |
| `Default` | - | `1x usn_mk46_air` (`Station3`) | **`1x DateBased_Torpedo` (`Station3`)** | `HISTORICAL_VERIFIED` | Fixes ungated `1962–1966` `Mk 46` carriage; carries single `Mk 44` (`NavWeaps Tech-115`) until `usn_mk46_air` `IOCDate=1967`, then `1x Mk 46` (`GHHF QH-50C`; `USNI Dec 1999`). |
| `ASW` | - | `1x usn_mk46_air` (`Station3`) | **`1x DateBased_Torpedo` (`Station3`)** | `HISTORICAL_VERIFIED` | Matches single-torpedo centerline ASW load (`1x Mk 44` in `1962–1966`, `1x Mk 46` in `1967–1970`; well within `2,303 lb` gross weight). |
| `ASWKiller` | - | `2x usn_mk44_air` (`Station1`, `Station2`) | **Unchanged** | `HISTORICAL_VERIFIED` | Exact match to `NAVAIR 00-110AHD50-3` Loading Condition I (`2x Mk 44` = `866 lb` payload, `2,303 lb` takeoff weight) across `1962–1970`. |

## Primary & Accredited Sources

1. U.S. Navy / NAVAIR, [NAVAIR 00-110AHD50-3 Standard Aircraft Characteristics: QH-50C DASH (30 May 1963)](https://www.aahs-online.org/images/Navy_SAC/QH-50C.pdf) (weights, `33.6 gal` internal fuel, `80 kn` max speed, `70.65 nmi` combat range, `2x Mk 44` primary ASW loading condition)
2. Gyrodyne Helicopter Historical Foundation, [QH-50C Performance Summary & Production History](https://www.gyrodynehelicopters.com/qh-50c1.htm) (confirms `MK-44 Torpedo (2)` and `MK-46 Torpedo (1)` ordnance loads and 1962–1965 fleet deliveries)
3. U.S. Naval Institute, [Naval History Magazine (December 1999): The Unmanned Helicopter](https://www.usni.org/magazines/naval-history-magazine/1999/december/unmanned-helicopter) (confirms production QH-50C/D carried either one Mk 46 or two Mk 44 acoustic homing torpedoes)
4. NavWeaps, [Tech-115: Unmanned Aerial Vehicles in Navy Service During the Cold War](https://www.navweaps.com/index_tech/tech-115.pdf) (confirms single or twin Mk 44 torpedo carriage on DASH)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-31.
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 4 loadouts (`Empty`, `Default`, `ASW`, `ASWKiller`) plus the `DateBased_Torpedo` tooltip (`Mk-44` / `1967: Mk-46 Mod 2`) on 2026-12-31: confirmed `Source: Historical Aircraft Loadouts`, clean single centerline `Mk-46 Mod 2` fit on `Default`/`ASW`, clean twin `Mk-44` fit on `ASWKiller`, clean `Empty` frame and skids, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
