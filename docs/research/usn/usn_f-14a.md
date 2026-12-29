# Research Dossier: `usn_f-14a` (Grumman F-14A Tomcat)

![Verification Status: AUTHENTIC_FLAGGED](https://img.shields.io/badge/Verification%20Status-AUTHENTIC__FLAGGED-d29922)

- **Sea Power Aircraft ID:** `usn_f-14a` (`original/aircraft/usn_f-14a.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1975|1991` (`original/aircraft/usn_f-14a_squadrons.ini`; first operational USN deployment September 1974, VF-1/VF-2 aboard USS *Enterprise* CVN-65)
- **Modeled Variant:** Grumman F-14A Tomcat (`AN/AWG-9` radar, `TCS`, `AircraftRWR`, `AircraftDECM_Med`, internal 20mm `M61A1` Vulcan cannon with 675 rounds, 8 primary weapon stations)
- **Verification Status:** `AUTHENTIC_FLAGGED` (`HISTORICAL_VERIFIED` for 1974–1985; `AUTHENTIC_FLAGGED` for 1986+ because `AIM-54C` does not exist in Sea Power v0.9.3's 471 vanilla munitions — `usn_aim-54a` retained under the vanilla-munitions-only policy and logged in `docs/ASSET_GAPS.md`)
- **Mod Override File:** `mod/aircraft/usn_f-14a.ini`

## Weapon IOC / FOC Reconciliation (`DateBased_*` vs. Vanilla `ammunition/*.ini`)

Sea Power displays per-munition `IOCDate` (low-availability / early service) and `FOCDate` (wide fleet deployment) from `original/ammunition/*.ini` alongside each aircraft's `DateBased_*` switchover years.

| Family | Munition ID | Vanilla `IOCDate` | Vanilla `FOCDate` | Verified Historical Service Date (USN) | Vanilla `usn_f-14a` Switch Year | Modded Switch Year | Rationale |
|---|---|---:|---:|---|---:|---:|---|
| Sidewinder | `usn_aim-9h` | 1972 | 1974 | USN service 1972 | `0` | `0` | Standard USN Sidewinder at F-14A Sept 1974 deployment |
| Sidewinder | `usn_aim-9l` | 1978 | 1982 | Production 1976; fleet deliveries 1977; operational ~1978 | `1977` | `1978` | Aligns with vanilla `IOCDate=1978` and USN operational fleet fielding (prevents pre-IOC date contradiction) |
| Sidewinder | `usn_aim-9m` | 1981 | 1986 | USN deliveries began 1983 (Navy.mil / USMC Fact Sheet) | `1985` | `1983` | Front-line F-14A carrier air wings received AIM-9M at 1983 delivery start (within vanilla IOC 1981 / FOC 1986) |
| Sparrow | `usn_aim-7e4` | - | 1974 | F-14 AWG-9 Sparrow variant from 1974 | `0` | `0` | Initial F-14A Sparrow |
| Sparrow | `usn_aim-7f` | 1976 | 1980 | IOC April 1976 (Air Force Magazine / CBO) | `1977` | `1976` | Matches both historical April 1976 IOC and vanilla `IOCDate=1976` |
| Sparrow | `usn_aim-7m` | 1982 | 1985 | Operational service FY83 / 1983 (Air Force Magazine) | `1983` | `1983` | Matches historical FY83 operational fielding (within vanilla IOC 1982 / FOC 1985) |
| Phoenix | `usn_aim-54a` | 1975 | 1980 | Operational 1974 (NAVAIR Backgrounder) | `0` | `0` | Standard F-14A long-range missile from 1974 |
| Phoenix | *(AIM-54C)* | N/A | N/A | Fleet deployment 1985; IOC Dec 1985/1986 (NAVAIR / NTSP) | *(commented out)* | `ENGINE_ASSET_GAP` | `usn_aim-54c.ini` absent from vanilla; retained `usn_aim-54a` under vanilla-munitions-only policy |

## Hardpoint Mapping (NATOPS vs. Sea Power `usn_f-14a.ini`)

Per `NAVEDTRA 14024` / `NAVEDTRA 14313` (F-14 Missile Control System, Fig. 15-4), `NAVAIR 01-F14AAD-1` NATOPS, and `NAVAIR 00-110AF14-1` SAC, the F-14A has 8 primary external/semi-submerged weapon stations (1A/1B, 2, 3, 4, 5, 6, 7, 8A/8B), maximum carrier landing (trap) weight **54,000 lb**, and an internal M61A1 20mm Vulcan cannon (675 rounds).

| Sea Power Station | Real F-14A Station | Position | Supported Racks / Stores in `mod/aircraft/usn_f-14a.ini` |
|---|---|---|---|
| `WeaponSystem1` `Station1` | Station 1A | Left Wing Glove Outer Rail | `DateBased_Sidewinder` (`AIM-9` only) |
| `WeaponSystem1` `Station2` | Station 8A | Right Wing Glove Outer Rail | `DateBased_Sidewinder` (`AIM-9` only) |
| `WeaponSystem1` `Station3` | Station 1B | Left Wing Glove Bottom Multipurpose Pylon | `DateBased_Sidewinder`, `DateBased_Sparrow\|Rack1` |
| `WeaponSystem1` `Station4` | Station 8B | Right Wing Glove Bottom Multipurpose Pylon | `DateBased_Sidewinder`, `DateBased_Sparrow\|Rack1` |
| `WeaponSystem1` `Station5` | Station 3 (LAU-92 well) | Fuselage Tunnel Forward Left | `DateBased_Sparrow\|Rack1` |
| `WeaponSystem1` `Station6` | Station 6 (LAU-92 well) | Fuselage Tunnel Forward Right | `DateBased_Sparrow\|Rack1` |
| `WeaponSystem1` `Station7` | Station 5 (LAU-92 well) | Fuselage Tunnel Center Forward (`x=0, z=+0.0265`) | `DateBased_Sparrow\|Rack1` |
| `WeaponSystem1` `Station8` | Station 4 (LAU-92 well) | Fuselage Tunnel Center Aft (`x=0, z=-0.0275`) | `DateBased_Sparrow\|Rack1` (authorized with forward Phoenix on 3R/6R per `NAVAIR 01-F14AAD-1`) |
| `WeaponSystem1` `Station9` | Station 2 | Left Engine Nacelle Fuel Tank | `usn_tank_267_f-14` (267/280-gal FPU-1/A) |
| `WeaponSystem1` `Station10` | Station 7 | Right Engine Nacelle Fuel Tank | `usn_tank_267_f-14` (267/280-gal FPU-1/A) |
| `WeaponSystem2` `Station1` | Station 3R (Phoenix pallet) | Fuselage Tunnel Forward Left (`z=+0.0425`) | `DateBased_Phoenix` |
| `WeaponSystem2` `Station2` | Station 6R (Phoenix pallet) | Fuselage Tunnel Forward Right (`z=+0.0425`) | `DateBased_Phoenix` |
| `WeaponSystem2` `Station3` | Station 4R (Phoenix pallet) | Fuselage Tunnel Aft Left (`z=-0.0225`) | `DateBased_Phoenix` |
| `WeaponSystem2` `Station4` | Station 5R (Phoenix pallet) | Fuselage Tunnel Aft Right (`z=-0.0225`) | `DateBased_Phoenix` |

Note on `usn_tank_267_f-14`: retained on Stations 9 & 10 because it carries the native F-14A 3D tank mesh; vanilla `usn_tank_267_f-14.ini` doubles per-tank `Fuel=1636` kg and is left untouched under the vanilla-munitions-only policy.

## Loadout Audit (Vanilla vs. Modded)

| Loadout Key | Vanilla v0.9.3 | Modded (`Historical Aircraft Loadouts`) | Status | Historical Evidence |
|---|---|---|---|---|
| `Empty` | Clean, 675 rds 20mm M61A1, 25 chaff (`Phoenix_Pallets,Drop_Tanks` hidden) | Unchanged | `HISTORICAL_VERIFIED` | Matches `NAVAIR 00-110AF14-1` clean gun configuration |
| `Ferry` | 2x 267-gal tanks (Phoenix pallets left visible) | 2x 267-gal tanks + `SubModelsToHide=Phoenix_Pallets` | `HISTORICAL_VERIFIED` | Matches `NAVAIR 00-110AF14-1` Configuration 9 (Ferry Range) |
| `Default` | 4x AIM-54, 2x AIM-7, 2x AIM-9, 2x tanks (duplicate of `AirToAirIntercept`) | **2-3-2 Fleet CAP:** 2x AIM-54 (fwd tunnel), 3x AIM-7 (glove + aft tunnel), 2x AIM-9, 2x tanks | `HISTORICAL_VERIFIED` (1974-1985) / `AUTHENTIC_FLAGGED` (1986+, no AIM-54C) | `NAVAIR 01-F14AAD-1` explicitly authorizes AIM-7 on Station 4 with AIM-54 on Stations 3 & 6; standard Cold War CVW fleet CAP load |
| `AirToAir` | 4x AIM-7, 4x AIM-9, 2x tanks (`Phoenix_Pallets` hidden) | Unchanged weapons/stations; corrected `DateBased_*` dates | `HISTORICAL_VERIFIED` | Matches `NAVEDTRA 14024`, NNAM F-14A spec, and US Navy fighter escort / air superiority doctrine |
| `AirToAirLongRange` | 1x AIM-54 (asymmetric left fwd), 2x AIM-7, 2x AIM-9, 2x tanks | **2-3-2 Fleet CAP:** 2x AIM-54 (fwd tunnel), 3x AIM-7 (glove + aft tunnel), 2x AIM-9, 2x tanks | `HISTORICAL_VERIFIED` (1974-1985) / `AUTHENTIC_FLAGGED` (1986+, no AIM-54C) | Mapped to `AirToAirLongRange` because Sea Power Unit Reference, Flight Ops, and DCM only expose `AvailableLoadouts=` keys (0/143 vanilla aircraft list `Default`); preserves three distinct selectable roles (2-3-2 CAP, 0-4-4 Phoenix-free escort, 4-2-2 FAD) using canonical vanilla loadout keys |
| `AirToAirIntercept` | 4x AIM-54, 2x AIM-7, 2x AIM-9, 2x tanks (`ReadyUpTime=30`) | **4-2-2 Heavy Fleet Air Defense:** 4x AIM-54, 2x AIM-7, 2x AIM-9, 2x tanks (`ReadyUpTime=30`), corrected `DateBased_*` | `HISTORICAL_VERIFIED` (1974-1985) / `AUTHENTIC_FLAGGED` (1986+, no AIM-54C) | Maximum practical carrier-recoverable Phoenix load within F-14A 54,000 lb carrier max trap weight limit (6x AIM-54 exceeded routine carrier bringback margins) |

## Primary & Accredited Sources

1. **Tier 1:** U.S. Navy, `NAVAIR 00-110AF14-1`, Standard Aircraft Characteristics - Navy Model F-14A Aircraft (July 1974 & April 1977): https://www.ibiblio.org/hyperwar/USN/SAC/F-14A_TomcatSAC-7704.pdf
2. **Tier 1:** U.S. Navy, `NAVAIR 01-F14AAD-1`, NATOPS Flight Manual (store station numbers 1A-8B and authorized simultaneous loading of AIM-7 on Station 4 with AIM-54 on Stations 3 and 6): https://info.publicintelligence.net/F14AAD-1.pdf
3. **Tier 1:** U.S. Navy, `NAVEDTRA 14024` & `NAVEDTRA 14313`, Aviation Ordnanceman - F-14 Missile Control System & Weapons Stations (Fig. 15-4): https://navyaviation.tpub.com/14024/css/Missile-Control-System-416.htm and https://legacy.maritime.org/doc/pdf/aviationordnanceman.pdf
4. **Tier 1:** Naval Air Systems Command (NAVAIR), Backgrounder - AIM-54 Phoenix Missile (1974 AIM-54A operational; 1984-1985/1986 AIM-54C FRP/fleet/IOC): https://www.navair.navy.mil/node/12701
5. **Tier 1:** U.S. Navy Fact File, AIM-9 Sidewinder (AIM-9M deliveries 1983): https://www.navy.mil/Resources/Fact-Files/Display-FactFiles/Article/2168989/aim-9x-sidewinder-missile/
6. **Tier 1:** U.S. Marine Corps / U.S. Navy Fact Sheet, AIM-9 Sidewinder (AIM-9L production 1976 / deliveries 1977; AIM-9M deliveries 1983): https://www.miramar.marines.mil/News/Press-Release-View/Article/164061/aim-9-sidewinder/
7. **Tier 1:** Congressional Budget Office (CBO), Past Trends in Procurement of Air Intercept Missiles (AIM-7F, AIM-7M, AIM-9L, AIM-9M procurement windows): https://www.cbo.gov/sites/default/files/cbofiles/ftpdocs/51xx/doc5103/doc20-entire.pdf
8. **Tier 2:** National Naval Aviation Museum (NHHC), F-14A Tomcat Specifications & History: https://www.history.navy.mil/content/history/museums/nnam/explore/collections/aircraft/f/f-14a-tomcat.html
9. **Tier 2:** Air Force Magazine (May 2007), USAF/USN Air-to-Air Weapons Almanac (AIM-7F IOC April 1976; AIM-7M operational FY83; AIM-9M IOC circa 1983): https://www.airandspaceforces.com/PDF/MagazineArchive/Magazine%20Documents/2007/May%202007/0507weapons2.pdf
10. **Tier 2:** MAPS Air Museum, Grumman F-14 Tomcat Fact Sheet (Cold War 2-3-2, 4-2-2, 0-4-4 configurations): https://mapsairmuseum.org/wp-content/uploads/2024/02/F-14-Tomcat.pdf

## In-Game Verification

- **Verified (2026-12-28, Sea Power v0.9.3, session log `2026-12-28_session_5.html`):** Mod loads with `Source: Historical Aircraft Loadouts` in Unit Reference, zero `usn_f-14a` errors in session log, `Ferry` hides `Phoenix_Pallets`, `AirToAir` (0-4-4) and `AirToAirIntercept` (4-2-2) render cleanly with `AIM-9M` / `AIM-7M` / `AIM-54A` at 1985-05-09.
- **Verified (2026-12-28, Sea Power v0.9.3, session log `2026-12-28_session_6.html`):** All five selectable loadouts (`AirToAirLongRange` 2-3-2, `AirToAir` 0-4-4, `AirToAirIntercept` 4-2-2, `Empty`, `Ferry`) visually verified in Unit Reference at 1985-05-09; `Station8` aft centerline AIM-7M on `AirToAirLongRange` renders cleanly centered between the rear Phoenix pallets with zero clipping and zero `usn_f-14a` log errors.