# Research Dossier: `usn_f-14a` (Grumman F-14A Tomcat)

![Verification Status: AUTHENTIC_FLAGGED](https://img.shields.io/badge/Verification%20Status-AUTHENTIC__FLAGGED-d29922)

- **Sea Power Aircraft ID:** `usn_f-14a` (`original/aircraft/usn_f-14a.ini`, v0.9.3 Build 261116)
- **Squadron Service Window:** `ServiceDate=1975|1991` (`original/aircraft/usn_f-14a_squadrons.ini`; first operational USN deployment September 1974, VF-1/VF-2 aboard USS Enterprise CVN-65)
- **Modeled Variant:** Grumman F-14A Tomcat (`AN/AWG-9` radar, `TCS`, `AircraftRWR`, `AircraftDECM_Med`, internal 20mm `M61A1` Vulcan cannon with 675 rounds, 8 primary weapon stations)
- **Status Notes:** `HISTORICAL_VERIFIED` for 1974–1985; flagged for 1986+ because `AIM-54C` does not exist in Sea Power v0.9.3's 471 vanilla munitions (`usn_aim-54a` retained under the vanilla-munitions-only policy and logged in `docs/ASSET_GAPS.md`).
- **Mod Override File:** `mod/aircraft/usn_f-14a.ini`

## Weapon IOC / FOC Reconciliation

Sea Power displays per-munition `IOCDate` (low-availability / early service) and `FOCDate` (wide fleet deployment) from `original/ammunition/*.ini` alongside each aircraft's `DateBased_*` switchover years.

| Chain / Gate | Vanilla Setting | Modded Setting | Vanilla IOCDate / FOCDate | Historical Basis |
|---|---|---|---|---|
| `DateBased_Sidewinder` | `0,usn_aim-9h\|1977,usn_aim-9l\|1985,usn_aim-9m` | **`0,usn_aim-9h\|1978,usn_aim-9l\|1983,usn_aim-9m`** | `usn_aim-9h`: 1972 / 1974; `usn_aim-9l`: 1978 / 1982; `usn_aim-9m`: 1981 / 1986 | `AIM-9H` entered USN service in 1972 (standard at F-14A Sept 1974 deployment). `AIM-9L` entered production 1976 with fleet deliveries 1977 and operational fielding ~1978 (1978 aligns with vanilla `IOCDate=1978` and prevents pre-IOC contradiction). `AIM-9M` USN deliveries began in 1983 (Navy.mil / USMC Fact Sheet), equipping front-line F-14A air wings within vanilla 1981–1986 IOC–FOC. |
| `DateBased_Sparrow` | `0,usn_aim-7e4\|1977,usn_aim-7f\|1983,usn_aim-7m` | **`0,usn_aim-7e4\|1976,usn_aim-7f\|1983,usn_aim-7m`** | `usn_aim-7e4`: - / 1974; `usn_aim-7f`: 1976 / 1980; `usn_aim-7m`: 1982 / 1985 | `AIM-7E-4` was the initial F-14 AWG-9 Sparrow from 1974. `AIM-7F` reached IOC in April 1976 (Air Force Magazine / CBO), matching vanilla `IOCDate=1976`. `AIM-7M` entered operational service in FY83 / 1983 (Air Force Magazine), within vanilla 1982–1985 IOC–FOC. |
| `DateBased_Phoenix` | `0,usn_aim-54a` (`1986,usn_aim-54c` commented out) | **Unchanged (`0,usn_aim-54a`; `AIM-54C` `ENGINE_ASSET_GAP`)** | `usn_aim-54a`: 1975 / 1980; `AIM-54C`: absent from vanilla | `AIM-54A` entered operational service in 1974 (NAVAIR Backgrounder). `AIM-54C` reached fleet deployment in 1985 and IOC Dec 1985/1986 (NAVAIR / NTSP), but `usn_aim-54c.ini` is absent from vanilla v0.9.3; `usn_aim-54a` is retained under the vanilla-munitions-only policy and logged in `docs/ASSET_GAPS.md`. |

## Hardpoint Mapping

Per `NAVEDTRA 14024` / `NAVEDTRA 14313` (F-14 Missile Control System, Fig. 15-4), `NAVAIR 01-F14AAD-1` NATOPS, and `NAVAIR 00-110AF14-1` SAC, the F-14A has 8 primary external/semi-submerged weapon stations (1A/1B, 2, 3, 4, 5, 6, 7, 8A/8B), maximum carrier landing (trap) weight **54,000 lb**, and an internal M61A1 20mm Vulcan cannon (675 rounds).

| Sea Power Station | Real Station | Position | Supported Racks / Stores in `mod/aircraft/usn_f-14a.ini` |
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

Note on `usn_tank_267_f-14`: retained on Stn 9, 10 because it carries the native F-14A 3D tank mesh; vanilla `usn_tank_267_f-14.ini` doubles per-tank `Fuel=1636` kg (`3,272 kg` across both stations vs. `~1,636–1,724 kg` real 2x 267-gal FPU-1/A capacity per DTIC AD0767937) and is left untouched under the vanilla-munitions-only policy (logged as `BUG-020` in `docs/GAME_BUGS.md`).

## Loadout Audit

| Loadout Key | Date Gate | Vanilla Stores | Modded Stores | Verdict | Historical Basis |
|---|---|---|---|---|---|
| `Empty` | - | Clean, 675 rds 20mm M61A1, 25 chaff (`Phoenix_Pallets,Drop_Tanks` hidden) | Unchanged | `HISTORICAL_VERIFIED` | Matches `NAVAIR 00-110AF14-1` clean gun configuration. |
| `Ferry` | - | 2x 267-gal tanks (Stn 9, 10; Phoenix pallets left visible) | 2x 267-gal tanks (Stn 9, 10) + `SubModelsToHide=Phoenix_Pallets` | `HISTORICAL_VERIFIED` | Matches `NAVAIR 00-110AF14-1` Configuration 9 (Ferry Range); vanilla missing pallet hide logged as `BUG-021`. |
| `Default` | - | 4x AIM-54, 2x AIM-7, 2x AIM-9, 2x tanks (duplicate of `AirToAirIntercept`) | **2-3-2 Fleet CAP:** 2x AIM-54 (WS2 Stn 1, 2), 3x AIM-7 (WS1 Stn 3, 4, 8), 2x AIM-9 (WS1 Stn 1, 2), 2x tanks (WS1 Stn 9, 10) | `AUTHENTIC_FLAGGED` | Hidden fallback. `HISTORICAL_VERIFIED` for 1974–1985; flagged for 1986+ because `AIM-54C` is absent in vanilla (`usn_aim-54a` retained). `NAVAIR 01-F14AAD-1` authorizes AIM-7 on Station 4 with AIM-54 on Stations 3 and 6 (standard Cold War CVW fleet CAP load). |
| `AirToAir` | - | 4x AIM-7 (WS1 Stn 5–8), 4x AIM-9 (WS1 Stn 1–4), 2x tanks (WS1 Stn 9, 10; `Phoenix_Pallets` hidden) | Unchanged stores/stations; corrected `DateBased_*` dates | `HISTORICAL_VERIFIED` | Matches `NAVEDTRA 14024`, NNAM F-14A specifications, and U.S. Navy fighter escort / air superiority doctrine (0-4-4 Phoenix-free load). |
| `AirToAirLongRange` | - | 1x AIM-54 (asymmetric left fwd), 2x AIM-7, 2x AIM-9, 2x tanks | **2-3-2 Fleet CAP:** 2x AIM-54 (WS2 Stn 1, 2), 3x AIM-7 (WS1 Stn 3, 4, 8), 2x AIM-9 (WS1 Stn 1, 2), 2x tanks (WS1 Stn 9, 10) | `AUTHENTIC_FLAGGED` | `HISTORICAL_VERIFIED` for 1974–1985; flagged for 1986+ (`AIM-54C` absent in vanilla). Replaces asymmetric vanilla 1x AIM-54 (`BUG-021`); mapped to `AirToAirLongRange` because Sea Power UI only exposes `AvailableLoadouts=` keys, preserving three distinct selectable roles (2-3-2 CAP, 0-4-4 escort, 4-2-2 FAD) with canonical keys. |
| `AirToAirIntercept` | - | 4x AIM-54 (WS2 Stn 1–4), 2x AIM-7 (WS1 Stn 3, 4), 2x AIM-9 (WS1 Stn 1, 2), 2x tanks (WS1 Stn 9, 10; `ReadyUpTime=30`) | Unchanged stores/stations (`ReadyUpTime=30`); corrected `DateBased_*` dates | `AUTHENTIC_FLAGGED` | `HISTORICAL_VERIFIED` for 1974–1985; flagged for 1986+ (`AIM-54C` absent in vanilla). 4-2-2 Heavy Fleet Air Defense load is the maximum practical carrier-recoverable Phoenix fit within the F-14A 54,000 lb carrier max trap weight limit (6x AIM-54 exceeded routine carrier bringback margins). |

## Primary & Accredited Sources

1. U.S. Navy, [NAVAIR 00-110AF14-1: Standard Aircraft Characteristics — Navy Model F-14A Aircraft (July 1974 & April 1977)](https://www.ibiblio.org/hyperwar/USN/SAC/F-14A_TomcatSAC-7704.pdf)
2. U.S. Navy (Internet Archive), [NAVAIR 01-F14A-1: F-14A NATOPS Flight Manual](https://archive.org/details/navair-01-f-14-a-1-natops-flight-manual-f-14-a) and [NAVAIR 01-F14AAD-1: F-14D NATOPS Flight Manual](https://archive.org/details/navair-01-f-14-aad-1-natops-2004-edition-f-14-d) (store station numbers 1A–8B and authorized simultaneous loading of AIM-7 on Station 4 with AIM-54 on Stations 3 and 6)
3. U.S. Navy, [NAVEDTRA 14024: Aviation Ordnanceman — F-14 Missile Control System (Fig. 15-4)](https://navyaviation.tpub.com/14024/css/Missile-Control-System-416.htm) and [NAVEDTRA 14313: Aviation Ordnanceman](https://legacy.maritime.org/doc/pdf/aviationordnanceman.pdf)
4. Naval Air Systems Command (NAVAIR), [Backgrounder — AIM-54 Phoenix Missile](https://www.navair.navy.mil/node/12701) (1974 AIM-54A operational; 1984–1985/1986 AIM-54C FRP/fleet/IOC)
5. Naval Air Systems Command (NAVAIR), [AIM-9M Sidewinder](https://www.navair.navy.mil/product/AIM-9M-Sidewinder) and Naval Weapons Center China Lake (DTIC ADA238425, Internet Archive), [Notable Achievements of the Naval Weapons Center / China Lake Products in the Fleet, 1944–1989](https://archive.org/details/DTIC_ADA238425) (AIM-9L and AIM-9M Navy fleet fielding)
6. U.S. Marine Corps / U.S. Navy Fact Sheet, [AIM-9 Sidewinder](https://www.miramar.marines.mil/News/Press-Release-View/Article/164061/aim-9-sidewinder/) (AIM-9L production 1976 / deliveries 1977; AIM-9M deliveries 1983)
7. Congressional Budget Office (CBO), [Past Trends in Procurement of Air Intercept Missiles](https://www.cbo.gov/sites/default/files/cbofiles/ftpdocs/51xx/doc5103/doc20-entire.pdf) (AIM-7F, AIM-7M, AIM-9L, AIM-9M procurement windows)
8. National Naval Aviation Museum (NHHC), [F-14A Tomcat Specifications & History](https://www.history.navy.mil/content/history/museums/nnam/explore/collections/aircraft/f/f-14a-tomcat.html)
9. Air Force Magazine (May 2007), [USAF/USN Air-to-Air Weapons Almanac](https://www.airandspaceforces.com/PDF/MagazineArchive/Magazine%20Documents/2007/May%202007/0507weapons2.pdf) (AIM-7F IOC April 1976; AIM-7M operational FY83; AIM-9M IOC circa 1983)
10. MAPS Air Museum, [Grumman F-14 Tomcat Fact Sheet](https://mapsairmuseum.org/wp-content/uploads/2024/02/F-14-Tomcat.pdf) (Cold War 2-3-2, 4-2-2, 0-4-4 configurations)
11. Naval Air Development Center (DTIC AD0767937, Internet Archive), [Production Data Package, 267 Gallon External Fuel Tank (FPU-1/A, August 1973)](https://archive.org/details/DTIC_AD0767937)

## In-Game Verification

- **Automated Validation:** Passed `scripts/validate_mod.ps1` (0 errors) and synced via `scripts/sync_to_game.ps1` on 2026-12-28 (re-audited 2026-12-30 with zero INI changes).
- **Visual & Session Log Check:** Passed in-game Unit Reference inspection across all 5 selectable loadouts (`AirToAirLongRange` 2-3-2, `AirToAir` 0-4-4, `AirToAirIntercept` 4-2-2, `Empty`, `Ferry`) plus `DateBased_*` tooltips on 2026-12-28 at mission date `1985-05-09`: `Source: Historical Aircraft Loadouts` active, `Ferry` hides `Phoenix_Pallets`, `AIM-9M` / `AIM-7M` / `AIM-54A` resolve properly, `Station8` aft centerline AIM-7M on `AirToAirLongRange` renders cleanly centered between the rear Phoenix pallets with zero clipping, and confirmed zero mod or aircraft errors/warnings in `Player.log`.
